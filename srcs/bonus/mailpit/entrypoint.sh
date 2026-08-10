#!/usr/bin/bash

set -euo pipefail

if ! command -v mailpit >/dev/null 2>&1; then
	wget "https://github.com/axllent/mailpit/archive/refs/tags/v1.30.7.tar.gz" -O mailpit.tar
	tar -xf mailpit.tar
	cd mailpit-1.30.7
	chmod +x ./install.sh
	./install.sh
	cd ..
	rm -rf mailpit-1.30.7
fi

exec mailpit --webroot /mailpit
