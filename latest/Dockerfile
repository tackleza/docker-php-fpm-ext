FROM php:8.5-fpm-alpine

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

# 3. Install bundled PHP extensions
RUN install-php-extensions \
    bcmath \
    bz2 \
    calendar \
    exif \
    gd \
    gettext \
    gmp \
    intl \
    mysqli \
    opcache \
    pcntl \
    pdo_mysql \
    shmop \
    soap \
    sockets \
    sysvmsg \
    sysvsem \
    sysvshm \
    tidy \
    xsl \
    zip

# 4. Install pinned external extensions
COPY --from=ghcr.io/php/pie:1.5.2-bin /pie /usr/local/bin/pie
RUN set -eux; \
    apk add --no-cache imagemagick c-client; \
    apk add --no-cache --virtual .pie-build-deps $PHPIZE_DEPS libtool imagemagick-dev imap-dev krb5-dev openssl-dev; \
    pie install --no-cache imagick/imagick:3.8.1; \
    curl -fsSL --retry 3 https://pecl.php.net/get/mongodb-2.5.5.tgz -o /tmp/mongodb.tgz; \
    echo "0eaf84ff709f73183d80597f31ff02937f6aefde01eb895a0aa19334a290cec0  /tmp/mongodb.tgz" | sha256sum -c -; \
    mkdir /tmp/mongodb-source; \
    tar -xzf /tmp/mongodb.tgz -C /tmp/mongodb-source; \
    mv /tmp/mongodb-source/package.xml /tmp/mongodb-source/mongodb-2.5.5/package.xml; \
    install-php-extensions /tmp/mongodb-source/mongodb-2.5.5; \
    rm -rf /tmp/mongodb.tgz /tmp/mongodb-source; \
    pie install --no-cache phpredis/phpredis:6.3.0; \
    pie install --no-cache sirlouen/imap:1.1.2; \
    apk del .pie-build-deps; \
    rm -rf /root/.cache/composer

# 5. Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# 6. Entrypoint — auto-remaps www-data UID to match mounted volume owner
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
