# Minecraft Server — Java + Bedrock

A Docker-based Paper server for Java and Bedrock players, with plugin support.

## What this project provides
- Paper server with automatic latest stable build selection.
- Geyser + Floodgate for Bedrock cross-play.
- LuckPerms, EssentialsX, ViaVersion and ViaBackwards plugins.
- 12 GB Java heap allocation, suitable as a starting point on a 16 GB host.
- Persistent server data and automatic container restart.

> **Compatibility note:** No single server build supports literally every Minecraft version ever released. Paper targets a specific current Java version; ViaVersion/ViaBackwards broaden Java client compatibility within their supported ranges. Geyser supports Bedrock versions listed by the Geyser project. Update plugins and server software regularly.

## Requirements
- Linux VPS or dedicated host with Docker Engine and Docker Compose plugin.
- 16 GB RAM recommended; at least 20 GB free disk space to start.
- Open inbound TCP port **25565** and UDP port **19132** in the host firewall and provider firewall.

GitHub stores this configuration; it does **not** host or keep the Minecraft server running.

## Start
1. Copy `.env.example` to `.env` and set a strong RCON password.
2. Run:
   ```bash
   docker compose up -d
   docker compose logs -f mc
   ```
3. Connect Java players to `YOUR_SERVER_IP:25565`.
4. Connect Bedrock players to `YOUR_SERVER_IP` port `19132`.

On first startup, Paper creates the Geyser configuration. Check `data/plugins/Geyser-Spigot/config.yml` and ensure the remote Java address is `auto`, the Bedrock listener port is `19132`, and `auth-type: floodgate`. Restart the container after changing it. Keep Floodgate installed.

## Plugins
Plugins are downloaded automatically from Modrinth on startup using the project slugs in `docker-compose.yml`. Review each plugin's official page and compatibility before upgrading. Add other Paper-compatible plugin project slugs to `MODRINTH_PROJECTS`.

## Memory
The container is configured with a 12 GB heap. This leaves roughly 4 GB for the OS, Docker and other processes. If the host runs other heavy services, lower `MEMORY` in `.env`.

## Admin
Use the server console:
- `op YOUR_JAVA_PLAYER_NAME`
- `whitelist on`
- `whitelist add PLAYER_NAME`

Use LuckPerms commands to manage ranks and permissions. Do not give OP to everyone.

## Backup and security
Back up the `./data` directory regularly. Keep RCON password private, do not expose RCON port 25575 publicly, and whitelist players if the server is private.

## Useful links
- Paper: https://papermc.io/
- Geyser: https://geysermc.org/
- Floodgate: https://geysermc.org/
- LuckPerms: https://luckperms.net/
- EssentialsX: https://essentialsx.net/
- ViaVersion: https://viaversion.com/
