#!/usr/bin/bash

set -euo pipefail

if [ ! -f /home/static_ws_user/static-website/index.html ]; then
	su static_ws_user -s /bin/bash -c "mkdir -p /home/static_ws_user/static-website"
	su static_ws_user -s /bin/bash -c "cp ./index.html /home/static_ws_user/static-website/index.html"
fi
rm -f ./index.html
