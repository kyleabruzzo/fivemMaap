# fivemMaap

a free, open source live web map for fivem with real time player positions

built in about 60 seconds with claude to prove a point: this does not need to cost €13.48

## why this exists

someone decided to [sell this exact concept](https://forum.cfx.re/t/paid-paylunes-fivemap/5392503) as a paid resource on the cfx forum. its a leaflet map, two json endpoints and a coordinate loop. thats it. no linear algebra, no proprietary tech, just a basic web map that the fivem community has had for free for years

so here it is. free. forever

## features

live web map, view the gta v map and player positions in any browser
real time tracking, player markers update every 2 seconds
json api with `/players` and `/config` endpoints, consumable by any tool
configurable page title stored in `config.json`
zero permissions, no ace, no commands, no in game ui

## installation

1. drop `fivemMaap` into your servers resources folder
2. add `ensure fivemMaap` to your `server.cfg`
3. open `http://your-server-ip:30120/fivemMaap/` in a browser

thats it

## configuration

edit `config.json`:

```json
{
  "pageTitle": "My Server Map"
}
```

## api

| endpoint | method | response |
|----------|--------|----------|
| `/fivemMaap/players` | GET | `[{ "id": 1, "name": "Player", "x": 0, "y": 0, "z": 0 }]` |
| `/fivemMaap/config` | GET | `{ "pageTitle": "..." }` |

## map tiles

place your leaflet compatible map tiles in `web/public/light/` using the `{z}/{x}/{y}.jpg` structure

## https / custom domain

use a reverse proxy (caddy, nginx, cloudflare tunnel) pointing to your fivem http port (default 30120). rewrite `/` to `/fivemMaap/` if needed

## license

do whatever you want with it. its free. dont sell it

## credits

5l_kyle, author
paylune, inspiration (thanks for the motivation to release this for free)
