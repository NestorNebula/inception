#!/usr/bin/bash

set -euo pipefail

if [ ! -f /var/www/adminer/index.php ]; then
	mkdir -p /var/www/adminer
	chown adminer:adminer /var/www/adminer
	su adminer -s /bin/bash -c "wget \"https://www.github.com/vrana/adminer/releases/download/v6.0.0/adminer-6.0.0.php\" -O /var/www/adminer/index.php"
fi

exec php-fpm8.2 -F
