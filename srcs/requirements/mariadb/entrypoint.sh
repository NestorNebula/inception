#! /usr/bin/bash

DB_NAME="${DB_NAME}"
DB_ADMIN="$(cat "${DB_ADMIN_FILE}")"
DB_ADMIN_PASSWORD="$(cat "${DB_ADMIN_PASSWORD_FILE}")"
DB_ROOT_PASSWORD="$(cat "${DB_ROOT_PASSWORD_FILE}")"

if [ ! -d /var/lib/mysql/"$DB_NAME" ]; then
	mariadb-install-db

	mariadbd --skip-networking --user=mysql &

	mariadb-admin ping --wait=30 || { echo "MariaDB server unable to start."; exit 1; }

	mariadb --user=root << EOF
	SET PASSWORD FOR 'root'@'localhost' = PASSWORD('${DB_ROOT_PASSWORD}');
	DELETE FROM mysql.user WHERE User='';
	DELETE FROM mysql.user WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');
	ALTER USER 'root'@'localhost' IDENTIFIED VIA mysql_native_password USING PASSWORD('${DB_ROOT_PASSWORD}');
	DROP DATABASE IF EXISTS test;
	DELETE FROM mysql.db WHERE Db='test' OR Db='test\\_%';
	FLUSH PRIVILEGES;
	CREATE DATABASE IF NOT EXISTS $DB_NAME;
	GRANT ALL ON $DB_NAME.* TO '$DB_ADMIN'@'%' IDENTIFIED BY  '$DB_ADMIN_PASSWORD';
	exit
EOF
	
	mariadb-admin shutdown
fi

exec mariadbd --user=mysql --bind-address=0.0.0.0
