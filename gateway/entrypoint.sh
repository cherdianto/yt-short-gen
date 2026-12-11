#!/bin/sh
# Creates the basic-auth file from env. Refuses to start without credentials,
# because self-hosted OpenShorts has no login of its own.
set -e
: "${BASIC_AUTH_USER:?BASIC_AUTH_USER must be set}"
: "${BASIC_AUTH_PASSWORD:?BASIC_AUTH_PASSWORD must be set}"
htpasswd -bc /etc/nginx/.htpasswd "$BASIC_AUTH_USER" "$BASIC_AUTH_PASSWORD" >/dev/null
