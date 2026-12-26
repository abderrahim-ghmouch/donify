#!/usr/bin/env bash
set -e

mkdir -p /run/nginx

# Support PaaS dynamic PORT (defaults to 80)
sed -i "s/__PORT__/${PORT:-80}/g" /etc/nginx/http.d/default.conf

exec /usr/local/bin/entrypoint.sh "$@"
