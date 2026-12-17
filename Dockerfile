FROM php:8.3-apache

# curl, mbstring, openssl, json, xml/dom/libxml, zlib are already compiled into the
# official php image, so only the extensions that are NOT built in are installed here.
RUN apt-get update && apt-get install -y --no-install-recommends \
        libxml2-dev libzip-dev libpng-dev libjpeg62-turbo-dev \
        libfreetype6-dev libicu-dev libgmp-dev unzip git \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" mysqli soap zip gd intl gmp opcache \
    && a2enmod rewrite headers expires deflate filter access_compat \
    && rm -rf /var/lib/apt/lists/*

# Fail the BUILD (not the installer page) if anything the CMS requires is missing.
RUN php -r 'foreach (["mysqli","curl","openssl","soap","gd","gmp","mbstring","intl","json","xml","zip","zlib","dom","libxml"] as $e) { if (!extension_loaded($e)) { fwrite(STDERR, "missing PHP ext: $e\n"); exit(1); } }'

COPY docker/apache-fusioncms.conf /etc/apache2/conf-available/fusioncms.conf
COPY docker/php-fusioncms.ini     /usr/local/etc/php/conf.d/fusioncms.ini
RUN a2enconf fusioncms

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html
COPY --chown=www-data:www-data . /var/www/html

RUN composer install --no-dev --no-interaction --prefer-dist --optimize-autoloader

# Pristine copies of the two directories that get bind-mounted at runtime. The
# entrypoint seeds an empty mount from these (a bind mount hides the image's files).
RUN mkdir -p /usr/src/fusioncms-defaults \
    && cp -a application/config /usr/src/fusioncms-defaults/config \
    && cp -a writable           /usr/src/fusioncms-defaults/writable \
    && chown -R www-data:www-data /var/www/html

COPY docker/entrypoint.sh /usr/local/bin/fusioncms-entrypoint
RUN chmod +x /usr/local/bin/fusioncms-entrypoint

EXPOSE 80
ENTRYPOINT ["fusioncms-entrypoint"]
CMD ["apache2-foreground"]
