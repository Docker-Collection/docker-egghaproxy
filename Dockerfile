FROM haproxytech/haproxy-alpine:3.5.0@sha256:31133e98829f801b74e43eac222fd40124990e4b3b864d24c41aa9bd7f6c84ce

RUN adduser --disabled-password --home /home/container container

USER container
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY ./entrypoint.sh /entrypoint.sh

CMD ["/bin/sh", "/entrypoint.sh"]