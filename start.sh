#!/bin/bash
# Arranque: MariaDB (en memoria temporal) + carga de datos + servidor web en el puerto 7860
set -e
DATA=/tmp/mysqldata
SOCK=/tmp/mysql.sock
M="mariadb --no-defaults -u root -S $SOCK"

echo ">> Iniciando MariaDB"
rm -rf "$DATA"; mkdir -p "$DATA"
mariadb-install-db --no-defaults --datadir="$DATA" --basedir=/usr \
  --auth-root-authentication-method=normal --skip-test-db > /tmp/install-db.log 2>&1 \
  || { cat /tmp/install-db.log; exit 1; }
mariadbd --no-defaults --datadir="$DATA" --socket="$SOCK" --pid-file=/tmp/mysql.pid \
  --port=3306 --bind-address=127.0.0.1 --skip-name-resolve \
  --innodb-buffer-pool-size=64M --performance-schema=OFF --max-connections=40 > /tmp/mariadb.log 2>&1 &

for i in $(seq 1 60); do
  mariadb-admin --no-defaults -u root -S "$SOCK" ping >/dev/null 2>&1 && break
  sleep 1
done
mariadb-admin --no-defaults -u root -S "$SOCK" ping || { echo "MariaDB no arranco"; cat /tmp/mariadb.log; exit 1; }

echo ">> Creando base maryclean_prod y cargando datos"
DBPASS=$(php -r 'echo bin2hex(random_bytes(12));')
JWT=$(php -r 'echo bin2hex(random_bytes(32));')
$M -e "CREATE DATABASE maryclean_prod CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'maryclean'@'127.0.0.1' IDENTIFIED BY '${DBPASS}';
CREATE USER 'maryclean'@'localhost' IDENTIFIED BY '${DBPASS}';
GRANT ALL PRIVILEGES ON maryclean_prod.* TO 'maryclean'@'127.0.0.1';
GRANT ALL PRIVILEGES ON maryclean_prod.* TO 'maryclean'@'localhost';
FLUSH PRIVILEGES;"
$M maryclean_prod < /app/01_maryclean_local.sql
$M maryclean_prod < /app/backend/app/Database/mejora_cierre_caja.sql
HASH=$(php -r "echo password_hash('Prueba123!', PASSWORD_DEFAULT);")
$M maryclean_prod -e "UPDATE Empleado SET password='${HASH}' WHERE username IN ('admin001','cajero001','recep001');"
TRG=$($M maryclean_prod -N -e "SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE();" || true)
echo ">> Triggers cargados: ${TRG}"

echo ">> ===== EVIDENCIA SQL EN PRODUCCION (inicio) ====="
$M maryclean_prod -t <<'SQLEOF' || echo ">> SQL: la evidencia fallo (no afecta al sistema)"
-- Evidencia SQL EN PRODUCCION: consulta del cierre de caja (ReporteModel::ejecutarCierreCaja) sobre pagos por rango de fechas.
-- Tabla aparte (Pago_prueba) con datos sinteticos, para no tocar los datos reales.
DROP TABLE IF EXISTS Pago_prueba;
CREATE TABLE Pago_prueba LIKE Pago;
INSERT INTO Pago_prueba (monto, metodo, fechaPago, idPedido)
SELECT 10.00, ELT(1 + seq % 3, 'Efectivo', 'Tarjeta', 'Yape/Plin'),
       TIMESTAMP('2026-01-01') + INTERVAL (seq % 340) DAY + INTERVAL (seq % 86400) SECOND, 1
FROM seq_1_to_200000;
SELECT CONCAT('>> SQL Volumen: ', COUNT(*), ' registros en Pago_prueba') AS resultado FROM Pago_prueba;

DROP PROCEDURE IF EXISTS medir_cierre;
DELIMITER //
CREATE PROCEDURE medir_cierre(IN etiqueta VARCHAR(40))
BEGIN
  DECLARE i INT DEFAULT 0;
  DECLARE t0 DATETIME(6);
  DECLARE x DECIMAL(14,2);
  DECLARE n INT;
  DECLARE mediana DECIMAL(12,4);
  DROP TEMPORARY TABLE IF EXISTS tiempos;
  CREATE TEMPORARY TABLE tiempos (ms DECIMAL(12,4));
  WHILE i < 18 DO
    SET t0 = NOW(6);
    SELECT COUNT(*), SUM(monto) INTO n, x FROM Pago_prueba
     WHERE fechaPago >= '2026-11-01 00:00:00' AND fechaPago < '2026-11-02 00:00:00';
    IF i >= 3 THEN
      INSERT INTO tiempos VALUES (TIMESTAMPDIFF(MICROSECOND, t0, NOW(6)) / 1000);
    END IF;
    SET i = i + 1;
  END WHILE;
  SELECT ms INTO mediana FROM tiempos ORDER BY ms LIMIT 7, 1;
  SELECT CONCAT('>> SQL ', etiqueta, ': mediana ', mediana, ' ms (15 mediciones, 3 de calentamiento)') AS resultado;
  SELECT CONCAT('>> SQL ', etiqueta, ': hash del resultado ',
         MD5(GROUP_CONCAT(CONCAT(metodo, ':', n, ':', total) ORDER BY metodo))) AS resultado
  FROM (SELECT metodo, COUNT(*) AS n, SUM(monto) AS total FROM Pago_prueba
        WHERE fechaPago >= '2026-11-01 00:00:00' AND fechaPago < '2026-11-02 00:00:00' GROUP BY metodo) r;
END//
DELIMITER ;

-- ANTES: sin indice
ALTER TABLE Pago_prueba DROP INDEX idx_pago_fechaPago;
SELECT '>> SQL ANTES (sin indice). SHOW INDEX:' AS resultado;
SHOW INDEX FROM Pago_prueba;
SELECT '>> SQL ANTES EXPLAIN:' AS resultado;
EXPLAIN SELECT COUNT(*), SUM(monto) FROM Pago_prueba WHERE fechaPago >= '2026-11-01 00:00:00' AND fechaPago < '2026-11-02 00:00:00';
CALL medir_cierre('ANTES');

-- DESPUES: con indice
CREATE INDEX idx_pago_fechaPago ON Pago_prueba (fechaPago);
SELECT '>> SQL DESPUES (con indice idx_pago_fechaPago). EXPLAIN:' AS resultado;
EXPLAIN SELECT COUNT(*), SUM(monto) FROM Pago_prueba WHERE fechaPago >= '2026-11-01 00:00:00' AND fechaPago < '2026-11-02 00:00:00';
CALL medir_cierre('DESPUES');

DROP PROCEDURE medir_cierre;
DROP TABLE Pago_prueba;
SQLEOF
echo ">> ===== EVIDENCIA SQL EN PRODUCCION (fin) ====="

echo ">> Escribiendo .env de produccion"
PORT="${PORT:-7860}"
HOSTNAME_PUB="${SPACE_HOST:-${RENDER_EXTERNAL_HOSTNAME:-localhost:${PORT}}}"
HOSTURL="https://${HOSTNAME_PUB}"
cat > /app/backend/.env <<ENVEOF
CI_ENVIRONMENT = production
LAB_ENABLED = false
app.baseURL = '${HOSTURL}/'
database.default.hostname = 127.0.0.1
database.default.database = maryclean_prod
database.default.username = maryclean
database.default.password = ${DBPASS}
database.default.DBDriver = MySQLi
database.default.port = 3306
jwt.secret = ${JWT}
cors.allowedOrigins = ${HOSTURL}
ENVEOF

echo ">> Servidor web en el puerto ${PORT} (${HOSTURL})"
cd /app/frontend
exec php -S 0.0.0.0:${PORT} -t /app/frontend /app/router.php
