#!/bin/bash
set -eux

docker build -t docker-postfix-ldap:ci .

docker run -d --name postfix-smoke \
  -e DOMAIN=example.test \
  -e LDAP_SERVER_HOST=ldap://127.0.0.1 \
  -e LDAP_BIND_PW=unused \
  -e SASLAUTHD_PATH=/var/spool/postfix/var/run/saslauthd \
  -e MYDESTINATION=example.test \
  docker-postfix-ldap:ci

sleep 3

docker exec postfix-smoke postfix status

docker rm -f postfix-smoke