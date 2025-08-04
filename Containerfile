FROM alpine:3.22

RUN apk add --no-cache nginx curl openssl socat bash vim && \
    curl https://get.acme.sh | sh

# Default nginx config
COPY default.conf /etc/nginx/http.d/default.conf

# Scripts
COPY entrypoint.sh /entrypoint.sh
COPY add_domain.sh /add_domain.sh
RUN chmod +x /entrypoint.sh /add_domain.sh

EXPOSE 80 443

CMD ["/entrypoint.sh"]

