FROM alpine:3.21

RUN apk add --no-cache bash coreutils util-linux procps iputils bind-tools libc-utils
WORKDIR /opt/diagnostic
COPY app/ ./app/
RUN chmod +x ./app/diagnostic.sh ./app/health-check.sh
ENTRYPOINT ["/opt/diagnostic/app/diagnostic.sh"]
CMD ["help"]
