# ---------- Etapa 1: compilar el frontend ----------
FROM node:22 AS fe
RUN git clone https://github.com/drax3l/maryClean_Frontend.git /fe
WORKDIR /fe
RUN git checkout 6961633
WORKDIR /fe/frontend
RUN npm install && npm run build

# ---------- Etapa 2: backend + base de datos + servidor ----------
FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive TZ=America/Lima
RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates git unzip curl tzdata mariadb-server \
      php-cli php-mysql php-intl php-mbstring php-xml php-curl \
    && rm -rf /var/lib/apt/lists/*
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

RUN userdel -r ubuntu 2>/dev/null || true; useradd -m -u 1000 user
RUN mkdir -p /app && chown user:user /app
USER user
WORKDIR /app

RUN git clone -b fix/validacion-final https://github.com/DavidEduardoCruz/Maryclean_backend.git backend
RUN cd backend && composer install --no-dev --optimize-autoloader --no-interaction

COPY --from=fe --chown=user:user /fe/frontend/dist /app/frontend
COPY --chown=user:user 01_maryclean_local.sql router.php start.sh /app/
RUN chmod +x /app/start.sh

ENV PHP_CLI_SERVER_WORKERS=2
EXPOSE 7860
CMD ["/app/start.sh"]
