#!/bin/sh
mkdir -p /run/mysqld /run/nginx
chown -R mysql:mysql /run/mysqld /var/lib/mysql
rm -f /run/mysqld/mysqld.pid /run/mysqld/mysqld.sock

pgrep -x mariadbd >/dev/null || mariadbd --user=mysql --skip-networking=0 --bind-address=127.0.0.1 &
sleep 4
pgrep -x php-fpm83 >/dev/null || php-fpm83
pgrep -x nginx >/dev/null && nginx -s stop
exec nginx -g "daemon off;"
