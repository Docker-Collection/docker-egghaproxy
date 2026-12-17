FROM haproxytech/haproxy-alpine:3.5.0@sha256:7ed6846d98797881a742d1e2a3f9ade0e91d6156e12d7402b38bc0edd372795b

RUN adduser --disabled-password --home /home/container container

USER container
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY ./entrypoint.sh /entrypoint.sh

CMD ["/bin/sh", "/entrypoint.sh"]