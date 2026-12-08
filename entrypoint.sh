#!/bin/sh
set -e

if [ -z "$PROXY_USER" ] || [ -z "$PROXY_PASS" ]; then
  echo "Error: PROXY_USER and PROXY_PASS environment variables must be set."
  exit 1
fi

# Create .htpasswd file
htpasswd -bc /etc/nginx/.htpasswd "$PROXY_USER" "$PROXY_PASS"

# Hand off to the official nginx entrypoint
exec /docker-entrypoint.sh nginx -g "daemon off;"
