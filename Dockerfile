FROM nginx:alpine

# Install htpasswd utility
RUN apk add --no-cache apache2-utils

# Copy configuration template and entrypoint script
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
