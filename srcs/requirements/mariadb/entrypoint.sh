#! /usr/bin/bash

DB_NAME="${DB_NAME}"
DB_USER="${DB_USER}"
DB_PASSWORD="${DB_PASSWORD}"

if [ ! -d /var/lib/mysql/"$DB_NAME" ]; then
	mariadb-install-db

	mariadbd --skip-networking --user=mysql &

	mariadb-admin ping --wait=30 || { echo "MariaDB server unable to start."; exit 1; }

	mariadb --user=root << EOF
	CREATE DATABASE IF NOT EXISTS $DB_NAME;
	GRANT ALL ON $DB_NAME.* TO '$DB_USER'@'%' IDENTIFIED BY  '$DB_PASSWORD';
	exit
EOF
	
	mariadb-admin shutdown
fi

exec mariadbd --user=mysql
