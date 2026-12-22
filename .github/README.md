<br/>
<p align="center">
  <a href="https://github.com/FusionWowCMS/FusionCMS">
    <img src="[application/themes/default/assets/images/logo/fusion-logo-docker.svg](https://github.com/Dark-MMO/FusionCMS-Docker/blob/main/application/themes/default/assets/images/logo/fusion-logo-docker.svg)" alt="FusionCMS Docker Logo">
  </a>

<h3 align="center">FusionCMS-Docker</h3>

  <p align="center">
    <a href="https://github.com/FusionWowCMS/FusionCMS/wiki"><strong>Explore the docs »</strong></a>
    <br/>
    <br/>
    <a href="https://github.com/FusionWowCMS/FusionCMS/issues">Report Bug</a>
  </p>
</p>

[![Downloads](https://img.shields.io/github/downloads/FusionWowCMS/FusionCMS/total)](https://github.com/FusionWowCMS/FusionCMS/releases "Releases") ![Contributors](https://img.shields.io/github/contributors/FusionWowCMS/FusionCMS?color=dark-green) ![Issues](https://img.shields.io/github/issues/FusionWowCMS/FusionCMS) [![Discord](https://img.shields.io/discord/1116706973828775976.svg)](https://discord.gg/tnWTkZ7akZ "Our community hub on Discord") [![CodeFactor](https://www.codefactor.io/repository/github/fusionwowcms/fusioncms/badge/main)](https://www.codefactor.io/repository/github/fusionwowcms/fusioncms/overview/main)

## Docker Compose

Create a file named `compose.yaml` in your project directory:

```yaml

# FusionCMS - GUI-friendly (TrueNAS Custom App, Portainer, etc.): no build context,
# no .env/env_file, everything inline.
#
# PERSISTENT STORAGE - pick ONE option (default = Option A):
#
#   Option A (default): Docker-managed named volumes. Nothing to create or chown;
#            Docker stores them itself. Works anywhere.
#   Option B: host folders (bind mounts), e.g. TrueNAS datasets under /mnt/.
#            Easier to browse/back up. To switch: comment out the three "Option A"
#            volume lines and the top-level `volumes:` block at the bottom,
#            then uncomment the three "Option B" lines and fix the paths.
#
# WARNING: `docker compose down -v` (or deleting the app with "remove volumes")
# permanently deletes Option A data, including the database.

services:
  fusioncms:
    image: ghcr.io/dark-mmo/fusioncms-docker:latest
    container_name: fusioncms
    restart: unless-stopped
    ports:
      - "8080:80"
    environment:
      TZ: UTC
    volumes:
      # Option A - named volumes (default)
      - fusioncms_config:/var/www/html/application/config
      - fusioncms_writable:/var/www/html/writable
      # Option B - host folders (adjust paths)
      # - /mnt/your-volume/fusioncms/config:/var/www/html/application/config
      # - /mnt/your-volume/fusioncms/writable:/var/www/html/writable
    depends_on:
      mariadb:
        condition: service_healthy
    networks:
      - fusion

  mariadb:
    image: mariadb:10.11
    container_name: fusioncms-db
    restart: unless-stopped
    # Optional while installing: speeds up the SQL import. Remove afterwards
    # if you want full durability.
    command: ["--innodb-flush-log-at-trx-commit=2"]
    environment:
      MARIADB_DATABASE: fusioncms
      MARIADB_USER: fusioncms
      MARIADB_PASSWORD: CHANGE_ME          # must not be empty
      MARIADB_ROOT_PASSWORD: CHANGE_ME_TOO # must not be empty
    volumes:
      # Option A - named volume (default)
      - fusioncms_mariadb:/var/lib/mysql
      # Option B - host folder (adjust path)
      # - /mnt/your-volume/fusioncms/mariadb:/var/lib/mysql
    healthcheck:
      test: ["CMD", "healthcheck.sh", "--connect", "--innodb_initialized"]
      interval: 10s
      timeout: 5s
      retries: 10
      start_period: 30s
    networks:
      - fusion

networks:
  fusion:

# Needed for Option A only. Remove this block when using Option B.
volumes:
  fusioncms_config:
  fusioncms_writable:
  fusioncms_mariadb:


```

Start FusionCMS with:

```bash
docker compose up -d
```

Check running containers:

```bash
docker ps
```

FusionCMS will be available at:

```
http://localhost:8080
```



## Table Of Contents

* [About the Project](#about-the-project)
* [Getting Started](#getting-started)
    * [Prerequisites](#prerequisites)
    * [Security Tips](#security-tips)
* [Contributing](#contributing)
* [License](#license)
* [Authors](#authors)

## About The Project

FusionCMS is a free, open-source content management system. Server owners all around the world rely upon FusionCMS for
its ease of use and development, safe and secure codebase and dedication to simplicity.

### Supported emulators

| Emulator                                 | Status |
|------------------------------------------|:--------:|
| TrinityCore old base                     | ✅ |
| TrinityCore SRP6                         | ✅ |
| TrinityCore SRP6 v2                      | ✅ |
| TrinityCore Classic (TBC, Wotlk, Cata)   | ✅ |
| Skyfire SRP6                             | ✅ |
| Skyfire old base                         | ✅ |
| AzerothCore old base                     | ✅ |
| AzerothCore SRP6                         | ✅ |
| Cmangos                                  | ✅ |
| Vmangos                                  | ✅ |
| Mangos one - two - three                 | ✅ |
| OregonCore                               | ✅ |

### Supported expansions

| Expansions                             | Status |
|--------------------------------------|:--------:|
| Classic                              | ✅ |
| TBC                                  | ✅ |
| Wotlk                                | ✅ |
| Cataclysm                            | ✅ |
| Mists of Pandaria                    | ✅ |
| Warlords of Draenor                  | ✅ |
| Legion                               | ✅ |
| Battle For Azeroth                   | ✅ |
| Shadowlands                          | ✅ |
| Dragonflight                         | ✅ |
| The War Within                       | ✅ |
| Midnight                             | ✅ |
| Classic TBC                          | ✅ |
| Classic Wotlk                        | ✅ |
| Classic Cataclysm                    | ✅ |
| Classic Mists of Pandaria            | ✅ |
| Forever                              | ✅ |

## Getting Started

### Download

[Latest release](https://github.com/FusionWowCMS/FusionCMS/releases/latest)

### Installation
Read the [Installation Guide](https://github.com/FusionWowCMS/FusionCMS/wiki/Installation-Guide).

### Prerequisites

| Requirements                           | Description                                                                                |
|----------------------------------------|--------------------------------------------------------------------------------------------|
| PHP 8.3.0 or above                     | (Extensions: mysqli, curl, openssl, soap, mbstring, json, zip, gd, intl and gmp)           |
| Apache / Nginx                         | (Modules: mod_rewrite, mod_headers, mod_expires, mod_deflate, mod_filter)                  |
| Pre installed World of Warcraft Server | (with the databases of: Auth, Characters and World)                                        |
| MySQL / Mariadb Server                 | >= 5.6 / 10.3                                                                              |

### Security Tips
> [!IMPORTANT]
> Read the [Security Tips](SECURITY.md).

## Contributing

Contributions are what make the open source community such an amazing place to be learn, inspire, and create. Any
contributions you make are **greatly appreciated**.

* If you have suggestions for adding or removing projects, feel free
  to [open an issue](https://github.com/FusionWowCMS/FusionCMS/issues/new) to discuss it, or directly create a pull
  request after you edit the *README.md* file with necessary changes.
* Please make sure you check your spelling and grammar.
* Create individual PR for each suggestion.
* Please also read through
  the [Code Of Conduct](https://github.com/FusionWowCMS/FusionCMS/blob/main/.github/CODE_OF_CONDUCT.md) before posting
  your first idea as well.

### Creating A Pull Request

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

FusionCMS is source-available software distributed under
the FusionCMS Proprietary Source-Available License v1.0.

The license permits private modification, self-hosting,
and operation of publicly accessible websites and gaming
realms without requiring publication of private modifications.

Developers are also permitted to create, sell, and distribute
independent themes, modules, plugins, and extensions for FusionCMS.

Selling, redistributing, or sublicensing FusionCMS itself
or modified versions of its core software is prohibited.

See [LICENSE.md](https://github.com/FusionWowCMS/FusionCMS/blob/main/LICENSE) for the complete license terms.

## Sponsor this project
> <img src="https://raw.githubusercontent.com/Nightprince/cryptoicons/master/SVG/btc.svg" width="15" height="15"> BTC: 18yAioyePZYdvmiqMafFDP5AJ5iRCoGSP

> <img src="https://raw.githubusercontent.com/Nightprince/cryptoicons/master/SVG/eth.svg" width="15" height="15"> ETH(ERC20): 0x8Dfe266213BCBc94AEB5002cbaC3fF102a45C2d1

> <img src="https://raw.githubusercontent.com/Nightprince/cryptoicons/master/SVG/usdt.svg" width="15" height="15"> USDT(TRC20): 18yAioyePZYdvmiqMafFDP5AJ5iRCoGSP

> <img src="https://raw.githubusercontent.com/Nightprince/cryptoicons/master/SVG/ton.svg" width="15" height="15"> TON: EQBUvnyxEEryVdUI9ir8Dd1EvpWGqAP9nKNXBWyWgyF2DTdz

## Authors & Contributors

This project exists thanks to:

- **[Jesper Lindström](https://github.com/jesperlindstrom)** (FusionCMS)
- **[Xavier Geernick](https://github.com/XavierGeerinck)**
- **[FusionGen](https://github.com/FusionGen/FusionGEN)**

<a href="https://github.com/FusionWowCMS/FusionCMS/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=FusionWowCMS/FusionCMS" />
</a>

## Links

<a href="https://discord.gg/tnWTkZ7akZ">
    <img src="https://discord.com/api/guilds/1116706973828775976/widget.png?style=banner2" alt="Discord">
</a>
