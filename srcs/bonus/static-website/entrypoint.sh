#!/usr/bin/bash

set -euo pipefail

cd /home/static_ws_user/files;
for file in *; do
	if [ ! -f "/home/static_ws_user/static-website/'$file'" ]; then
		su static_ws_user -s /bin/bash -c "cp '$file' /home/static_ws_user/static-website/'$file'"
	fi
done
cd ..
rm -rf files
