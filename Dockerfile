FROM haproxytech/haproxy-alpine:3.5.1@sha256:bd77dbf4a6ef261d3b87c35658e8a155514f66e03d173159cfb3209bbdf6a642

RUN adduser --disabled-password --home /home/container container

USER container
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY ./entrypoint.sh /entrypoint.sh

CMD ["/bin/sh", "/entrypoint.sh"]