FROM alpine:3.23
LABEL description="Download CardDAV VCards and upload as phonebook to AVM FRITZ!Box"

# docker build --progress=plain -t carddav2fb_custom:latest .

VOLUME [ "/data" ]

# Install dependencies for carddav2fb
RUN set -xe && \
    apk update && apk upgrade && \
    apk add --no-cache --virtual=run-deps \
        php-cli \
        php-curl \
        php-dom \
        php-ftp \
        php-gd \
        php-mbstring \
        php-simplexml \
        php-tokenizer \
        php-xml \
        php-xmlreader \
        php-xmlwriter \
        composer && \
    apk del --progress --purge && \
    rm -rf /var/cache/apk/*

# Copy carddav2fb and install php dependencies
COPY . /srv
RUN mkdir -p /data && \
    cd /srv && \
    composer install --no-dev && \
    chmod +x /srv/carddav2fb /srv/docker-entrypoint && \
    ln -s /data/config.php .

ENTRYPOINT [ "/srv/docker-entrypoint" ]
