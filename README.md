# highgroup.at

The HighGroup website: an overview of our browser games, in German. Plain HTML and CSS without scripts or a build step.

## Structure

- `site/`: the pages, images and the font, served as they are
- `nginx.conf`, `Dockerfile`: the web server image
- `deploy/`: files for the server, see [deploy/README.md](deploy/README.md) (German)

## Run locally

```sh
python -m http.server 8080 -d site
```

Then open http://localhost:8080.

## Rules for changes

- Load nothing from other servers: no web fonts, embeds or analytics. The page needs no consent banner because of that, and `nginx.conf` blocks it.
- Update `site/datenschutz/index.html` whenever the site starts to store or process something new.

## Credits

Lettering: [Overpass](https://github.com/RedHatOfficial/Overpass), [SIL Open Font License 1.1](site/font/LICENSE.txt). The banner pictures are taken from the games themselves.
