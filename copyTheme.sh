#!/bin/sh

THEME="v2-with-client-name"
CONTEXT="d3"

docker context use "$CONTEXT"

echo Removing old theme...
docker exec --privileged -u root keycloak rm -rf "/opt/keycloak/themes/$THEME"

echo Copying theme...
docker cp "./$THEME" keycloak:/opt/keycloak/themes

echo Changing ownership...
docker exec --privileged -u root keycloak chown -R keycloak "/opt/keycloak/themes/$THEME"

echo Restarting...
docker restart keycloak
