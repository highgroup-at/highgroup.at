# highgroup.at auf dem Server

Der Dienst heißt am Server `website` und liegt unter `/opt/highgroup-at/website/`. Der Container ist nur über den gemeinsamen Caddy im Docker-Netz `highgroup` erreichbar.

## Neue Version veröffentlichen

Auf GitHub ein Release mit einem Tag wie `v1.0.0` anlegen. Der Workflow baut `ghcr.io/highgroup-at/website`, der Server holt sich das neue Image innerhalb weniger Minuten selbst. Solange im Impressum oder Datenschutz noch Platzhalter wie `{{WOHNORT}}` stehen, bricht der Workflow ab.

Nach dem ersten Release muss das Paket auf GitHub einmal auf „Public“ gestellt werden, damit der Server es ohne Token laden kann.

## Bestimmte Version festhalten

In `/opt/highgroup-at/website/.env` `WEBSITE_TAG=v1.0.0` eintragen und den Updater starten:

```sh
sudo systemctl start website-update.service
```
