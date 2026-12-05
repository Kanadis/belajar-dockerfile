FROM php:8.4-cli-alpine

RUN apk add --no-cache unzip

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app

COPY . .

RUN composer install --no-dev --no-interaction

RUN mkdir -p /app/data

EXPOSE 8000

CMD touch /app/data/database.sqlite && php artisan migrate --force\
  && php artisan db:seed --force &&php artisan serve --host=0.0.0.0 --port=8000