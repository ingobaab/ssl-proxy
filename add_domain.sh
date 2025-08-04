#!/bin/sh

DOMAIN="$1"
TARGET="$2"  # z. B. 172.17.0.3:80

if [ -z "$DOMAIN" ] || [ -z "$TARGET" ]; then
  echo "Usage: $0 domain.tld target_host:port"
  exit 1
fi

CERT_PATH="/etc/nginx/ssl/$DOMAIN"
mkdir -p "$CERT_PATH"

# Konfiguration für acmed erweitern
cat >> /etc/acme/acmed.yaml <<EOF

$DOMAIN:
  domains: ["$DOMAIN"]
  challenge:
    http:
      webroot: "/var/www/acme-challenges"
  key: "$CERT_PATH/privkey.pem"
  cert: "$CERT_PATH/fullchain.pem"
EOF

# acmed reload
kill -HUP $(pidof acmed)

# Warten bis Zertifikate bereit sind
echo "⏳ Warten auf Zertifikat für $DOMAIN ..."
for i in $(seq 1 30); do
  [ -f "$CERT_PATH/fullchain.pem" ] && break
  sleep 2
done

# nginx vhost generieren
cat > /etc/nginx/conf.d/$DOMAIN.conf <<EOF
server {
    listen 443 ssl;
    server_name $DOMAIN;

    ssl_certificate     $CERT_PATH/fullchain.pem;
    ssl_certificate_key $CERT_PATH/privkey.pem;

    location / {
        proxy_pass http://$TARGET;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
    }
}

server {
    listen 80;
    server_name $DOMAIN;
    location /.well-known/acme-challenge/ {
        root /var/www/acme-challenges;
    }
    return 301 https://\$host\$request_uri;
}
EOF

nginx -s reload
echo "✅ Domain $DOMAIN → $TARGET bereit"

