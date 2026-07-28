#!/usr/bin/bash

DB_NAME="${DB_NAME}"
DB_ADMIN="$(cat $DB_ADMIN_FILE)"
DB_USER="$(cat $DB_USER_FILE)"
DB_ADMIN_EMAIL="$(cat $DB_ADMIN_EMAIL_FILE)"
DB_ADMIN_PASSWORD="$(cat $DB_ADMIN_PASSWORD_FILE)"
DB_USER_PASSWORD="$(cat $DB_USER_PASSWORD_FILE)"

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
