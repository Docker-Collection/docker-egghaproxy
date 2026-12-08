FROM haproxytech/haproxy-alpine:3.5.0@sha256:a9941b8c42a386d1e56ade11731049215c12aeb23a930374ad5146ca7c243339

RUN adduser --disabled-password --home /home/container container

USER container
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY ./entrypoint.sh /entrypoint.sh

CMD ["/bin/sh", "/entrypoint.sh"]