FROM alpine:latest AS alpine
FROM n8nio/n8n:2.30.1
USER root
COPY --from=alpine /sbin/apk /sbin/apk
COPY --from=alpine /usr/lib/libapk.so* /usr/lib/
RUN apk add --no-cache python3 py3-pip bash curl jq
RUN pip3 install --break-system-packages requests pandas numpy
USER node
EXPOSE 5678
