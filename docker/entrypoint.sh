#!/usr/bin/env bash
set -e

# Ensure storage and cache directories exist and are writable
mkdir -p storage/framework/cache/data storage/framework/sessions storage/framework/views storage/logs bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache

# Ensure public/storage symlink points to the container's storage/app/public
if [ -L public/storage ]; then
    rm -f public/storage
fi
if [ ! -e public/storage ]; then
    php artisan storage:link --no-interaction || true
fi

# Run migrations automatically when enabled (e.g., on the app container)
if [ "${RUN_MIGRATIONS:-false}" = "true" ]; then
    php artisan migrate --force --no-interaction
fi

exec "$@"
