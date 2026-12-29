FROM alpine:3.19

RUN apk add --no-cache bash jq coreutils

COPY assets/ /opt/resource/
RUN chmod +x /opt/resource/*

WORKDIR /opt/resource
