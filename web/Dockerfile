FROM nginx:alpine

RUN mkdir -p /var/www/quake

COPY quakejs-web.tar.gz /tmp/
RUN tar -xzf /tmp/quakejs-web.tar.gz -C /var/www/quake/ && \
    rm /tmp/quakejs-web.tar.gz

RUN sed -i 's|http://|https://|g' /var/www/quake/ioquake3.js && \
    sed -i 's|ws://|wss://|g' /var/www/quake/ioquake3.js

COPY index.html /var/www/quake/index.html

COPY nginx.conf /etc/nginx/conf.d/default.conf

RUN chown -R nginx:nginx /var/www/quake

EXPOSE 80 443

CMD ["nginx", "-g", "daemon off;"]