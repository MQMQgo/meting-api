# syntax=docker/dockerfile:1

FROM php:8.3-apache

ENV COMPOSER_ALLOW_SUPERUSER=1

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        $PHPIZE_DEPS \
        libcurl4-openssl-dev \
        unzip \
    ; \
    docker-php-ext-install -j"$(nproc)" bcmath curl; \
    pecl install apcu; \
    docker-php-ext-enable apcu; \
    a2enmod headers rewrite; \
    echo "ServerName localhost" > /etc/apache2/conf-available/servername.conf; \
    a2enconf servername; \
    rm -rf /tmp/pear ~/.pearrc /var/lib/apt/lists/*

WORKDIR /var/www/html

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY composer.json composer.lock ./
RUN composer install --no-dev --prefer-dist --no-interaction --no-progress --no-scripts --optimize-autoloader

COPY . .

RUN set -eux; \
    mkdir -p cache/playlist; \
    chown -R www-data:www-data cache

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 CMD ["php", "-r", "$context = stream_context_create(array('http' => array('timeout' => 3))); $body = @file_get_contents('http://127.0.0.1/', false, $context); exit($body === false ? 1 : 0);"]
