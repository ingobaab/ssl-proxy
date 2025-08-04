#!/bin/sh

# Starte nginx
nginx

# Starte acmed
acmed -c /etc/acme/acmed.yaml &

# Container am Leben halten
tail -f /dev/null

