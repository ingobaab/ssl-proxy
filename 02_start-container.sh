#!/bin/sh



# Netzwerk nur erstellen, wenn es noch nicht existiert
podman network exists webnet     ||  podman network create webnet

# Volumes erstellen falls nicht vorhanden
#podman volume exists proxy_conf  || podman volume create proxy_conf
podman volume exists proxy_ssl   || podman volume create proxy_ssl
#podman volume exists proxy_acme  || podman volume create proxy_acme

# Container starten
podman run -d \
  --name ssl-proxy \
  --replace \
  --network webnet \
  -p 80:80 -p 443:443 \
  -v proxy_ssl:/etc/nginx/ssl \
  ssl-proxy
# -v proxy_conf:/etc/nginx/conf.d \
# -v proxy_acme:/etc/acme \

echo "Container ssl-proxy was started."
