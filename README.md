_This project has been created as part of the 42 curriculum by nhoussie._

---

### Table of Contents

- [Description](#description)
- [Instructions](#instructions)
   * [Prerequisites](#prerequisites)
   * [Installation](#installation)
- [Resources](#resources)
- [Project description](#project-description)
   * [Docker usage and sources included](#docker-usage-and-sources-included)
   * [Design choices](#design-choices)
   * [Comparisons](#comparisons)
---

## Description

This project's goal is to discover Docker and docker compose by setting up a small infrastructure composed of different services.

## Instructions


### Prerequisites

Before starting the project and creating the infrastructure, you need to make sure the necessary secrets and environment variables are available to the project.

The secrets should be located in the `~/secrets` repository on the machine running this project. The environment variables must be located in the `~/.env` file on the machine running this project.

You can change these values in the `Makefile`.

Fortunately, if you run `make`, it will warn you about anything missing in the project.

### Installation

You can run `make setup` to setup everything needed by the project. This is optional, as `make` already calls it in the background.

Once you are ready, run `make` from the project's root directory. If everything was configured well, the Docker infrastructure will then start.

## Resources

The [docker documentation](https://docs.docker.com/) is useful to manage the infrastructure.

The [Learn Docker, from the beginning series](https://softchris.github.io/pages/docker-one.html) is a great resource to understand Docker and docker compose.

AI was mainly used for concept reformulation and quality review of the project's code and documentation.

## Project description

### Docker usage and sources included

Each service is separated inside its own container and has its own Dockerfile.

The services each have their own directory, located either in `srcs/requirements` or in `srcs/bonus`. 

In each service directory, there is the service Dockerfile, as well as any configuration file that could be used by the Dockerfile to setup the service.

A `docker-compose.yml` takes care of calling every Dockerfile to set up the Docker infrastructure. It is located at the root of the `srcs` directory.

Finally, a `Makefile` located at the project's root repository calls the `docker-compose.yml` file using different `docker compose` commands.

### Design choices

As stated before, each service is isolated in its own container. Each Dockerfile only downloads the necessary packages to run the service.

The services then communicate together via the docker network that is set up in the `docker-compose.yml` file.

Each service can only access what it needs to work properly. Thus, services are only given access to volumes, environment variables and secrets that will be useful for them.

The infrastructure only exposes one port to the host machine (except for the `ftp-server`), NGINX port `443`. Different locations are configured in NGINX to access the web-based services.

### Comparisons

- Virtual Machines vs Docker

Virtual Machines emulate a full OS whereas Docker shares the host OS.  Docker is then much faster and lighter because it only loads the resources it needs to run, while a VM has to load the entire OS.

- Secrets vs  Environment Variables

Secrets are used to store sensitive  data such as credentials or API keys. Environment variables are used to store project configuration values that are not considered sensitive.

This project assumes that secrets are stored in a `secrets` directory and that environment variables are stored in a `.env` file.

- Docker Network vs Host Network

A Docker Network is an isolated network shared by one or multiple containers while the Host Network shares the host machine's network.

In this project, the services communicates with each other through a dedicated Docker Network.

- Docker Volumes vs Bind Mounts

Docker Volumes are persistent storage managed by Docker. They can be shared between multiple containers. Bind Mounts are persistent storage locations that aren't managed by Docker.

In this project, we use Docker Volumes that are bound to defined host locations. This allows Docker to be able to manage the volume while giving the Host the possibility to access the data stored in the volumes.
