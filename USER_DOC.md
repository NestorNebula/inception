# User documentation

This document explains how to use this project.

For more details, you can read the [developer documentation](DEV_DOC.md).

---

### Table of Contents

- [Services](#services)
- [Project start/stop](#project-startstop)
- [Accessing services](#accessing-services)
   * [WordPress](#wordpress)
   * [FTP](#ftp)
   * [Static Website](#static-website)
   * [Adminer](#adminer)
   * [Mailpit](#mailpit)
- [Setup environment](#setup-environment)
   * [Secrets](#secrets)
   * [Environment variables](#environment-variables)
- [Services status check](#services-status-check)

---

## Services

The stack proposes multiple services:

- An NGINX server, accessible by the host via port `443`. It gives access to the WordPress website, the Adminer page, the static website and to the Mailpit UI.
- A MariaDB database, used to store the data of the WordPress service.
- A WordPress website with redis cache
- redis, used by WordPress for caching
- An FTP server to access and modify WordPress data
- A static website, served by NGINX.
- Adminer, available via NGINX, giving the possibility to access and modify the MariaDB database's content
- Mailpit, used to catch and access emails sent by the WordPress server

## Project start/stop

If the credentials and environment variables are available to the project ([Setup environment](#setup-environment)), you can start the project from the root directory by typing:

```sh
make
```

This should start the project and the docker infrastructure. This might take some time to configure and start every container.

Once started, you have multiple ways to stop the project.

- `make stop`: This command will stop the containers, they can then be restarted by `make start`.
- `make down`/`make clean`: These commands will stop and remove the containers and their images. You can then restart the project by doing a `make up`.
- `make fclean`: This is a dangerous command. It will basically act as a project reset. Stopping and removing containers, images and docker volumes. The host directories containing the volumes data will be deleted as well. This also removes the `secrets` directory and the `.env` file. Use with caution.

Considering every possible command, if you want to start fresh, you can do a `make re`, which is the equivalent of a `make fclean` followed by a `make all` (`make`).

## Accessing services

For this documentation, we will assume that `domain_name` represents the `DOMAIN_NAME` environment variable that was [set up](#setup-environment).

### WordPress

Once the project is started and the containers are up and running, you can access the WordPress website at the address `https://domain_name`. 

You will be warned about a potential security issue once on the website. This is due to NGINX TLS self-signed certificate. You can click on the "Advanced" button and then on the "Proceed" one.

You should now be on the WordPress website landing page. 

To connect as an administrator, you should go to `https://domain_name/wp-admin`. This will redirect you to a login page. Enter the credentials you did [set up](#setup-environment) for your WordPress admin user.

You should now be on the WordPress website administration panel.

### FTP

The FTP server provides access to the WordPress files.

To interact with the FTP server, you will need an ftp client. We will assume that you use a Linux distro.

1. Install an ftp client
```sh
sudo apt install ftp
```
2. Connect to the FTP server
```sh
ftp domain_name
```
3. Enter the credentials you did [set up](#setup-environment) for your FTP user.

You should now be connected and have access to the WordPress files.

### Static Website

A static website can be accessed at `https://domain_name/static-website`.

### Adminer

To interact with the WordPress database, you can use the Adminer web interface provided.

1. Go to `https://domain_name/adminer`
2. Fill the login form using the username and password you did [set up](#setup-environment) for your DB admin as well as the `DB_NAME` environment variable. Use `mariadb:3306` as the server.

### Mailpit

Mailpit is available in the stack to manage emails sent by the WordPress application.

You can access the Mailpit UI via `https://domain_name/mailpit`.

## Setup environment

The project needs secrets and environment variables to work properly. For security reasons, they can't be accessible in the git repository. You will need to provide them.

If the prerequisites of the project can't be achieved, the project will fail to start or will not work properly.

### Secrets

The project expects to find a `~/secrets` directory that will be copied into the project.

This directory should contain the following files:
- `db_admin.txt`/`db_admin_password.txt`: The credentials for the database administrator.
- `db_root_password.txt`: The password of the database's root user.
- `ftp_user.txt`/`ftp_password.txt`: The credentials of the FTP user.
- `wp_admin.txt`/`wp_admin_email.txt`/`wp_admin_password.txt`: The credentials of the WordPress administrator.
- `wp_user.txt`/`wp_user_email.txt`/`wp_user_password.txt`: The credentials of the WordPress user.

### Environment variables

The project expects to find a `~/.env` file that will be copied into the project.

This file should only contain variables in the format `KEY=value`.

The following variables must be defined in the file:
- `DB_NAME`: The name of the WordPress database
- `DOMAIN_NAME`: The domain name used by the server
- `WP_TITLE`: The title of the WordPress application
- `USER_ID`: The user ID used for volumes permissions
- `GROUP_ID`: The group ID used for volumes permissions

## Services status check

To check that every service is working as expected:

1. Go to the `srcs` directory
```sh
cd srcs
```
2. Run the following command
```sh
docker compose ps
```

You should now see every running container, with their current status  and time of creation.

Additionally, from the project's root directory, you can see the containers logs by running:

```sh
make logs
```

You will then be able to see real-time logs from the different containers.
