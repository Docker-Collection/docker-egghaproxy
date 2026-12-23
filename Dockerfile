FROM haproxytech/haproxy-alpine:3.5.1@sha256:8c6055f98f6881d24577ac0e846c8fc67f4088e756c82a7fad04559aa1426f77

RUN adduser --disabled-password --home /home/container container

USER container
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY ./entrypoint.sh /entrypoint.sh

CMD ["/bin/sh", "/entrypoint.sh"]