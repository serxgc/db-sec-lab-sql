#!/bin/sh
mkdir -p /var/lib/postgresql/tls
cp /tls-src/server.crt /var/lib/postgresql/tls/server.crt
cp /tls-src/server.key /var/lib/postgresql/tls/server.key
chmod 600 /var/lib/postgresql/tls/server.key
chown postgres:postgres /var/lib/postgresql/tls/server.crt /var/lib/postgresql/tls/server.key
exec docker-entrypoint.sh postgres -c log_connections=on -c log_disconnections=on \
  -c ssl=on -c ssl_cert_file=/var/lib/postgresql/tls/server.crt \
  -c ssl_key_file=/var/lib/postgresql/tls/server.key
