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
