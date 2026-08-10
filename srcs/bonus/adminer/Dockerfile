FROM debian:bookworm

RUN apt update && \
	apt install wget ca-certificates php-fpm php-mysql -y --no-install-recommends && \
	rm -rf /var/lib/apt/lists/*

ARG USER_ID
ARG GROUP_ID

RUN groupadd --gid ${GROUP_ID} adminer && \
	useradd --uid ${USER_ID} --gid ${GROUP_ID} --create-home adminer && \
	mkdir -p /var/www/adminer && \
	chown adminer:adminer /var/www/adminer && \
	sed -i 's/\/run\/php\/php8.2-fpm.sock/0.0.0.0:9001/' /etc/php/8.2/fpm/pool.d/www.conf

COPY ./entrypoint.sh ./entrypoint.sh

RUN chmod +x ./entrypoint.sh

ENTRYPOINT [ "./entrypoint.sh" ]
