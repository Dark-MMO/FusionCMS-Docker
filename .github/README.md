<br/>
<p align="center">
  <a href="https://github.com/FusionWowCMS/FusionCMS">
    <img src="https://github.com/FusionWowCMS/FusionCMS/assets/12217476/e17a9db8-30dd-41bc-b4e9-30b66b55bc4f" alt="Logo">
  </a>

<h3 align="center">FusionCMS Docker</h3>

  <p align="center">
    <a href="https://github.com/FusionWowCMS/FusionCMS/wiki"><strong>Explore the docs »</strong></a>
    <br/>
    <br/>
    <a href="https://github.com/FusionWowCMS/FusionCMS/issues">Report Bug</a>
  </p>
</p>

[![Downloads](https://img.shields.io/github/downloads/FusionWowCMS/FusionCMS/total)](https://github.com/FusionWowCMS/FusionCMS/releases "Releases") ![Contributors](https://img.shields.io/github/contributors/FusionWowCMS/FusionCMS?color=dark-green) ![Issues](https://img.shields.io/github/issues/FusionWowCMS/FusionCMS) [![Discord](https://img.shields.io/discord/1116706973828775976.svg)](https://discord.gg/tnWTkZ7akZ "Our community hub on Discord") [![CodeFactor](https://www.codefactor.io/repository/github/fusionwowcms/fusioncms/badge/main)](https://www.codefactor.io/repository/github/fusionwowcms/fusioncms/overview/main)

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

## Docker Compose

Create a file named `compose.yaml` in your project directory:

```yaml

# TrueNAS "Custom App" / GUI-friendly: no build context, no .env/env_file, everything inline.
# Adjust the /mnt/your-volume/fusioncms/* host paths to your datasets.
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
      - /mnt/your-volume/fusioncms/config:/var/www/html/application/config
      - /mnt/your-volume/writable:/var/www/html/writable
    depends_on:
      mariadb:
        condition: service_healthy
    networks:
      - fusion

  mariadb:
    image: mariadb:10.11
    container_name: fusioncms-db
    restart: unless-stopped
    command: ["--innodb-flush-log-at-trx-commit=2"]
    environment:
      MARIADB_DATABASE: fusioncms
      MARIADB_USER: fusioncms
      MARIADB_PASSWORD: CHANGE_ME          
      MARIADB_ROOT_PASSWORD: CHANGE_ME_TOO
    volumes:
      - /mnt/flux/fusioncms/mariadb:/var/lib/mysql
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

The FusionCMS source is released under the [GNU AGPL v3](https://github.com/FusionWowCMS/FusionCMS/blob/main/LICENSE)

## Sponsor this project
> [!TIP]
> [Donate with Cryptocurrency](https://paylink.payment4.com/en/Fusion%20CMS/007d3e04-643d-4105-b113-d37ad09e747e)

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
