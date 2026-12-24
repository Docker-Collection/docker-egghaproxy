FROM haproxytech/haproxy-alpine:3.5.2@sha256:23aa48fd6ec7696c1deb35b3452496547ef902425881c879c266b5f8cab4ceb9

RUN adduser --disabled-password --home /home/container container

USER container
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY ./entrypoint.sh /entrypoint.sh

CMD ["/bin/sh", "/entrypoint.sh"]