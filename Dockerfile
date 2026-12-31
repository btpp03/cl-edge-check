FROM alpine:3.20
RUN apk add --no-cache curl python3
RUN mkdir -p /www && echo starting > /www/index.html
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 3000
ENTRYPOINT ["/entrypoint.sh"]
