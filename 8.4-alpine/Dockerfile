FROM php:8.4-fpm-alpine

# 1. Install Extension Installer Script
COPY --from=mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/

# 2. Install System Utilities (Linux Tools)
RUN apk update && apk add --no-cache \
    curl \
    git \
    iputils \
    nano \
    unzip \
    zip

# 3. Install ALL PHP Extensions
RUN set -eux; \
    curl -fsSL https://github.com/mongodb/mongo-php-driver/releases/download/2.5.5/mongodb-2.5.5.tgz -o /tmp/mongodb.tgz; \
    mkdir /tmp/mongodb-src; \
    tar -xzf /tmp/mongodb.tgz -C /tmp/mongodb-src --strip-components=1 mongodb-2.5.5; \
    tar -xOf /tmp/mongodb.tgz package.xml > /tmp/mongodb-src/package.xml; \
    git clone --quiet --recursive --depth 1 --branch 6.3.0 https://github.com/phpredis/phpredis.git /tmp/redis-src

RUN install-php-extensions \
    bcmath \
    bz2 \
    calendar \
    exif \
    gd \
    gettext \
    gmp \
    Imagick/imagick@3.8.1 \
    php/pecl-mail-imap@1.0.3 \
    intl \
    /tmp/mongodb-src \
    mysqli \
    opcache \
    pcntl \
    pdo_mysql \
    /tmp/redis-src \
    shmop \
    soap \
    sockets \
    sysvmsg \
    sysvsem \
    sysvshm \
    tidy \
    xsl \
    zip \
 && rm -rf /tmp/mongodb.tgz /tmp/mongodb-src /tmp/redis-src

# 4. Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# 5. Entrypoint — auto-remaps www-data UID to match mounted volume owner
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
