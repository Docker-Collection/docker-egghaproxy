FROM haproxytech/haproxy-alpine:3.5.0@sha256:8e89796bb25f2196a45240be0de1d02d4a7a9a9c31eae6d1137aaba41cb57b96

RUN adduser --disabled-password --home /home/container container

USER container
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY ./entrypoint.sh /entrypoint.sh

CMD ["/bin/sh", "/entrypoint.sh"]