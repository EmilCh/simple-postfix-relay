FROM alpine:latest
RUN apk add --no-cache postfix bash rspamd
COPY run.sh /run.sh
RUN chmod +x /run.sh
EXPOSE 25/TCP 465/TCP
ENTRYPOINT ["/run.sh"]
