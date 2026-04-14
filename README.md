# QuakeJS Docker-Compose Deploy

Production-ready, containerized deployment of QuakeJS using:

- A dedicated Node.js game server container
- An Nginx-powered web client container

This setup is designed to work around modern browser restrictions by serving secure WebSockets and HTTPS through a single endpoint.

## Core Features

- WebSocket multiplexing: Routes both `wss://` and `https://` traffic over port `443` through Nginx (helpful for strict browser policies, such as Firefox blocking non-standard WebSocket ports).
- Self-contained content: Serves game assets locally, avoiding external CDN dependencies.
- Quality-of-life defaults: Enforces HTTP to HTTPS redirects and assigns dynamic pseudo-random player names on join.

## Project Structure

Ensure your project directory matches this layout before deployment:

```text
.
├── docker-compose.yml
├── certs/
│   ├── quake_fullchain.crt   # SSL certificate
│   └── quake_key.crt         # SSL private key
├── server/
│   ├── Dockerfile
│   ├── entrypoint.sh
│   ├── quakejs-server.tar.gz       # Required (manual provisioning)
│   └── server.cfg
└── web/
    ├── Dockerfile
    ├── index.html
    ├── nginx.conf
    └── quakejs-web.tar.gz          # Required (manual provisioning)
```

## Game Archives Provisioning

> Legal notice: Original Quake III Arena assets (e.g. `pak0.pk3`) are copyrighted by id Software and cannot be distributed in public repositories. Use only legally obtained assets.

You must provide these two archives:

- `server/quakejs-server.tar.gz`
    - Contains `ioq3ded.js`
    - Contains a `baseq3/` directory with `.pk3` files
- `web/quakejs-web.tar.gz`
    - Contains `ioquake3.js`
    - Contains CSS
    - Contains an `assets/` directory (chunked web assets + `manifest.json`)

Sources:

- Build from [begleysm/quakejs](https://github.com/begleysm/quakejs) (fork from [inolen/quakejs](https://github.com/inolen/quakejs))
- Or use compatible open-source content (for example, OpenArena)

## Server Configuration

You can customize server rules, map rotation, and server details by editing [server/server.cfg](server/server.cfg).

Example configuration:

```cfg
seta sv_hostname "My Custom Arena"      // Server name shown to players
seta sv_maxclients 24                   // Maximum number of players
seta g_motd "Welcome to the fragfest!"  // Message of the day
seta fraglimit 50                       // Kills needed to win a match
seta timelimit 15                       // Match time limit in minutes

// Simple map rotation
set d1 "map q3dm1 ; set nextmap vstr d2"
set d2 "map q3tourney2 ; set nextmap vstr d3"
set d3 "map q3dm7 ; set nextmap vstr d1"
vstr d1
```

## Deployment

### 1. Add SSL Certificates

Place your cert files in the `certs/` directory.

For local testing, generate a self-signed certificate (you will need to bypass browser security warnings):

```bash
mkdir -p certs && openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout certs/quake_key.crt -out certs/quake_fullchain.crt -subj "/CN=localhost"
```

### 2. Build and Start

```bash
docker-compose up -d --build
```

## Usage

Open:

- `https://<your-server-ip-or-domain>/`

Controls:

- `ESC`: Open the game menu for setup and controls
- `~ + ESC` (tilde + ESC): Open the developer console (`/name YourName` to rename)
- `T`: Global chat
- `Y`: Team chat

## Acknowledgments and License

Built on work from id Software, [ioquake3](https://ioquake3.org/), [inolen/quakejs](https://github.com/inolen/quakejs), and [begleysm/quakejs](https://github.com/begleysm/quakejs).

- Infrastructure: MIT
- Engine: MIT/GPLv2
- Game assets: Proprietary (id Software)