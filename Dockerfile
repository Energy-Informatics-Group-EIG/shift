# Added for eig_new/tools/adopt_project.sh (site in web/). nginx + PHP 8.2, same as the EIG project template.
# Only web/ is copied into the web root; build scripts and template leftovers are removed from the image.
# web/data/ (ontology, vault, generated JSON) is committed, so every push to main redeploys with its content.
FROM php:8.2-fpm-alpine

RUN apk add --no-cache nginx supervisor \
 && mkdir -p /run/nginx /var/log/nginx \
 && rm -rf /var/www/html/*

COPY eig-docker/nginx.conf /etc/nginx/http.d/default.conf
COPY eig-docker/supervisord.conf /etc/supervisord.conf
COPY eig-docker/php-fpm-pool.conf /usr/local/etc/php-fpm.d/zz-eig.conf

COPY --chown=www-data:www-data web/ /var/www/html/
RUN rm -rf /var/www/html/scripts /var/www/html/includes-template /var/www/html/README.md \
           /var/www/html/includes/config.local.php /var/www/html/install.php /var/www/html/setup.php \
 && chmod 755 /var/www/html

EXPOSE 80
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisord.conf"]
