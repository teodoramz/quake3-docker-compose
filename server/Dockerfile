FROM debian:bullseye-slim

RUN apt-get update && apt-get install -y \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

RUN groupadd -r quake && useradd -r -g quake -m -d /home/quake -s /bin/bash quake

COPY quakejs-server.tar.gz /tmp/
RUN tar -xzf /tmp/quakejs-server.tar.gz -C /home/quake/ && \
    rm /tmp/quakejs-server.tar.gz

RUN find /home/quake/quakejs/build -type f -name "*.js" -exec sed -i 's/content.quakejs.com/quake-web/g' {} + && \
    chown -R quake:quake /home/quake/quakejs

COPY server.cfg /home/quake/quakejs/base/baseq3/server.cfg
RUN chown quake:quake /home/quake/quakejs/base/baseq3/server.cfg

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 27960

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]