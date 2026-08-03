FROM debian:bookworm

RUN apt update && \
	apt install php8.2-redis redis-server -y && \
	usermod -aG redis www-data

CMD [ "redis-server", "--protected-mode", "no" ]
