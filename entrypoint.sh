#!/bin/bash
set -euo pipefail

CMS_ROOT=/var/www/html
DEFAULTS=/usr/src/fusioncms-defaults

# Copy files that are MISSING from the (possibly empty, bind-mounted) target.
# Never overwrites: the installer-generated files (Database.php, owner.php,
# fusion.php, auth.php, cdn.php, config.php edits, writable/install/.lock) must survive.
seed() {
    mkdir -p "$2"
    cp -an "$1/." "$2/"
}

seed "$DEFAULTS/config"   "$CMS_ROOT/application/config"
seed "$DEFAULTS/writable" "$CMS_ROOT/writable"

for d in cache backups logs uploads install; do
    mkdir -p "$CMS_ROOT/writable/$d"
done

# The installer's folder check also wants application/modules writable (not persisted).
chown www-data:www-data "$CMS_ROOT/application/modules"

for dir in "$CMS_ROOT/application/config" "$CMS_ROOT/writable"; do
    chown -R www-data:www-data "$dir"
    chmod -R u+rwX,g+rwX "$dir"
done

if [ -f "$CMS_ROOT/writable/install/.lock" ]; then
    echo "[fusioncms] install lock present - installer disabled."
else
    echo "[fusioncms] no install lock - open the site to run the installer."
fi

exec docker-php-entrypoint "$@"
