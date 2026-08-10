#!/usr/bin/bash

set -euo pipefail

DB_NAME="${DB_NAME}"
DOMAIN_NAME="${DOMAIN_NAME}"
WP_TITLE="${WP_TITLE}"

DB_ADMIN="$(cat "$DB_ADMIN_FILE")"
DB_ADMIN_PASSWORD="$(cat "${DB_ADMIN_PASSWORD_FILE}")"
WP_ADMIN="$(cat "$WP_ADMIN_FILE")"
WP_USER="$(cat "$WP_USER_FILE")"
WP_ADMIN_EMAIL="$(cat "${WP_ADMIN_EMAIL_FILE}")"
WP_USER_EMAIL="$(cat "${WP_USER_EMAIL_FILE}")"
WP_ADMIN_PASSWORD="$(cat "${WP_ADMIN_PASSWORD_FILE}")"
WP_USER_PASSWORD="$(cat "${WP_USER_PASSWORD_FILE}")"

if [ ! -f /var/www/wordpress/wp-config.php ]; then
	mkdir -p /var/www/wordpress
	chown -R www-data:www-data /var/www
	cd /var/www/wordpress

	su www-data -s /bin/bash -c "wp core download"

	su www-data -s /bin/bash -c "wp config create --dbname=\"$DB_NAME\" --dbuser=\"$DB_ADMIN\" --dbpass=\"$DB_ADMIN_PASSWORD\" --dbhost=mariadb"

	su www-data -s /bin/bash -c "wp core install --url=\"https://${DOMAIN_NAME}\" --title=\"${WP_TITLE}\" --admin_user=\"$WP_ADMIN\" --admin_password=\"$WP_ADMIN_PASSWORD\" --admin_email=\"$WP_ADMIN_EMAIL\""

	su www-data -s /bin/bash -c "wp user create \"$WP_USER\"  \"$WP_USER_EMAIL\" --user_pass=\"$WP_USER_PASSWORD\""

	su www-data -s /bin/bash -c "wp plugin install redis-cache --activate"
	
	su www-data -s /bin/bash -c "wp plugin install wp-mail-smtp --activate"

	su www-data -s /bin/bash -c "wp wp-mail-smtp setup \
		--mail.from_email=noreply@'${DOMAIN_NAME}' \
		--mail.from_name=Inception \
		--mail.mailer=smtp \
		--smtp.host=mailpit \
		--smtp.port=1025 \
		--smtp.auth=0"

	su www-data -s /bin/bash -c "wp config set WP_REDIS_HOST redis"
	
	su www-data -s /bin/bash -c "wp redis enable"
fi

exec php-fpm8.2 -F
