# Developer documentation

This document describes more advanced ways to manage the project.

For an overview, you can read the [user documentation](USER_DOC.md).

---

### Table of Contents

- [Environment from scratch](#environment-from-scratch)
   * [Prerequisites](#prerequisites)
   * [Configuration files](#configuration-files)
   * [Secrets and environment variables](#secrets-and-environment-variables)
- [Project Build](#project-build)
   * [Makefile](#makefile)
   * [Docker Compose](#docker-compose)
- [Manage Containers and Volumes](#manage-containers-and-volumes)
   * [Manage Containers](#manage-containers)
   * [Manage Volumes](#manage-volumes)
- [Data Storage](#data-storage)

---

## Environment from scratch

### Prerequisites

This project needs to be run on a machine with a Linux OS.

docker and Docker Compose must be installed on your machine and docker should be running.

You can follow the [docker official documentation](https://docs.docker.com/compose/install/linux/) for the docker compose plugin installation.

The user you are connected with must be part of the docker group. A `HOME` variable should also be defined, that should point to the user home directory. It will be used for the volumes storage.

You will need a web browser to access the project's website.

You will also need to add the domain name you want to use in the `/etc/hosts` file, by adding the following line:

```text
127.0.0.1 domain_name
```

If you want to use the FTP server, you will also need an FTP client to connect with it.

### Configuration files

The main configuration file is the `docker-compose.yml` file located in the `srcs` directory.

It configures every service, volume and network parameters. Each service also has its own `Dockerfile` located in the service's directory.

Configuration files are provided for services that need it. The NGINX configuration file is the most important one, defining the configuration of the project's web server. You can find it in the NGINX directory (`srcs/requirements/nginx`).

### Secrets and environment variables

You can find directives about how to set up secrets and environments variables in the [user documentation](USER_DOC.md).

As a summary, you must set up every secret in a `.txt` file (with the filename corresponding to the secret) located in the `~/secrets` directory. The environment variables must be set inside the `~/.env` file in the `KEY=value` format.

The `~/secrets` directory and `~/.env` file will be copied inside the project while [building the project](#project-build).

The `docker-compose.yml` file located in the `srcs` directory lists every secret loaded in the project as well as which container has access to which secret/environment variable.

## Project Build

You can build and launch the project either by using the Makefile rules or by using Docker Compose commands.

### Makefile

The main rule provided by the `Makefile` to build the project is simply `make` (or `make all`), it will setup the project (volumes, environment variables, secrets), check the requirements and build and start the containers.

It is the recommended way to start the project as it provides checks for the project's requirements. Other rules and non-make commands doesn't provide these checks and could potentially fail.

The `Makefile` provides a few other build commands.

- `make build` will build the image of each service
- `make up` will build and start the containers. It is the equivalent of `make`, without the setup and the checks
- `make re` is a command that does a cleanup before rebuilding the project. It must be used with caution, as this will reset the project before rebuilding it.

### Docker Compose

Building the project with Docker Compose is an alternative to building it with the Makefile, but before doing it, you will have to manually do the setup provided by the `Makefile`.

You will need to create every directory used as a volume by the containers (the [data storage chapter](#data-storage) should give you enough information to set up these directories) and you will need to move the `secrets` directory and the `.env` file inside the project.

The `secrets` directory should be set at the project's root directory while the `~/.env` file should be set in the `srcs` directory.

Once the setup is done, and considering your setup meets the project requirements, you can go to the `srcs` directory to execute Docker Compose commands.

An alternative is to stay on the project's root directory and to add the flags `-f  srcs/docker-compose.yml` flag to every command. To be concise, we will choose the first option, but this one is still possible.

To build the project with Docker Compose, you have two main options.

- `docker compose build` will build the image of each service
- `docker compose up -d --build` will build and start the containers.

## Manage Containers and Volumes

The Docker Compose commands must be run either from the `srcs` directory or with the `-f srcs/docker-compose.yml` flag.

### Manage Containers

Once containers are [up and running](#project-build), you can manage them via different commands

- `make build`/`docker compose build` build the image of each service
- `make up`/`docker compose up -d --build` build and start the containers
- `make stop`/`docker compose stop` will stop the containers
- `make start`/`docker compose start` will restart stopped containers
- `make down`/`docker compose down` will stop and remove the containers

Each `make` command listed in the [manage containers section](#manage-containers) can be used with `ARGS`. For example:

```sh
make stop ARGS=mailpit
```

will only stop the `mailpit` container.

The Docker Compose commands can also apply on only one service by adding its name after the command.

```sh
docker compose start mariadb
```

will only start the `mariadb` container.

### Manage Volumes

For information about the project volumes, you can read the [data storage section](#data-storage).

To remove the docker volumes, you can use `docker compose down --volumes`. Note that, due to the way [data is stored](#data-storage), this will only remove the Docker volumes, but you will still have access to their data on the directories you bound them.

To remove a volume as well as all its data on its storage directory, you will need to:

1. Remove the Docker volumes
```sh
docker compose down --volumes
```
2. Remove the storage directory and its data
```sh
rm -rf <storage_directory>
```

The `make fclean` rule in the `Makefile` does that for all the volumes of the project. That is why it must be used with caution, there is no way to get back the data afterwards.

## Data Storage

The project uses Docker Volumes mounted on host computer directories.

This allows data persistence even when the Docker Volumes are removed. The [manage volumes chapter](#manage-volumes) goes into details for managing volumes and their data.

This project has four (4) volumes:

- `adminer_data` containing the Adminer data
- `db_data` storing the MariaDB content
- `wp_data` containing the WordPress content
- `static_ws_data` holding the files for the static website

Each volume will be mounted on the `${HOME}/data/${VOLUME}` directory.
