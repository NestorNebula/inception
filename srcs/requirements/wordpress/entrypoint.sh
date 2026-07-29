#!/usr/bin/bash

DB_NAME="${DB_NAME}"
DOMAIN_NAME="${DOMAIN_NAME}"
WP_TITLE="${WP_TITLE}"

DB_ADMIN="$(cat $DB_ADMIN_FILE)"
DB_USER="$(cat $DB_USER_FILE)"
DB_ADMIN_EMAIL="$(cat $DB_ADMIN_EMAIL_FILE)"
DB_USER_EMAIL="$(cat $DB_USER_EMAIL_FILE)"
DB_ADMIN_PASSWORD="$(cat $DB_ADMIN_PASSWORD_FILE)"
DB_USER_PASSWORD="$(cat $DB_USER_PASSWORD_FILE)"

if [ ! -f /var/www/html/wp-config.php ]; then
	mkdir -p /var/www/html
	chown -R www-data:www-data /var/www
	cd /var/www/html

	su www-data -s /bin/bash -c "wp core download"

	su www-data -s /bin/bash -c "wp config create --dbname=\"$DB_NAME\" --dbuser=\"$DB_ADMIN\" --dbpass=\"$DB_ADMIN_PASSWORD\" --dbhost=mariadb"

	su www-data -s /bin/bash -c "wp db create"

	su www-data -s /bin/bash -c "wp core install --url=\"https://${DOMAIN_NAME}\" --title=\"${WP_TITLE}\" --admin_user=\"$DB_ADMIN\" --admin_password=\"$DB_ADMIN_PASSWORD\" --admin_email=\"$DB_ADMIN_EMAIL\""

	su www-data -s /bin/bash -c "wp user create \"$DB_USER\"  \"$DB_USER_EMAIL\" --user_pass=\"$DB_USER_PASSWORD\""
fi

exec php-fpm8.2 -F
