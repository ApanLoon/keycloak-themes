# keycloak-themes

Themes for keycloak.

## v2-with-client-name
Simply replaces the realm display name with the client name on the login page.

## copyTheme.sh
Copies a theme folder into the docker container of keycloak. First it removes the folder, then it copies the theme, sets the owner on all files and restarts the keycloak container.