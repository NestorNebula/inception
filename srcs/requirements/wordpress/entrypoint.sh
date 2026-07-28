#!/usr/bin/bash

DB_NAME="${DB_NAME}"
DB_ADMIN_USER="${DB_ADMIN_USER}"
DB_USER="${DB_USER}"
DB_ADMIN_EMAIL="${DB_ADMIN_EMAIL}"
DB_ADMIN_PASSWORD="${DB_ADMIN_PASSWORD}"
DB_PASSWORD="${DB_PASSWORD}"

if [ ! -f /var/www/html/wp-config.php ]; then
	mkdir -p /var/www/html
	chown www-data:www-data /var/www/html
	cd /var/www/html

	su www-data -c "wp core download"

	su www-data -c "wp config create --dbname=\"$DB_NAME\" --dbuser=\"$DB_ADMIN_USER\" --dbpass=\"$DB_ADMIN_PASSWORD\" --dbhost=mariadb"

	su www-data -c "wp db create"

	su www-data -c "wp core install --url=\"https://nhoussie.42.fr\" --title=\"Inception\" --admin_user=\"$DB_ADMIN_USER\" --admin_password=\"$DB_ADMIN_PASSWORD\" --admin-email=\"$DB_ADMIN_EMAIL\""
fi

exec php-fpm8.2 -F
