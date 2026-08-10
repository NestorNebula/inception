FROM debian:bookworm

RUN apt update && \
	apt install curl ca-certificates wget unzip php-fpm php-cli php-mysql php php-redis php-gd -y --no-install-recommends && \
	rm -rf /var/lib/apt/lists/*

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
	php wp-cli.phar --info && \
	chmod +x wp-cli.phar && \
	mv wp-cli.phar /usr/local/bin/wp && \
	sed -i 's/\/run\/php\/php8.2-fpm.sock/0.0.0.0:9000/' /etc/php/8.2/fpm/pool.d/www.conf

ARG USER_ID
ARG GROUP_ID

RUN groupmod -g ${GROUP_ID} www-data && \
	usermod -u ${USER_ID} www-data

COPY ./entrypoint.sh ./entrypoint.sh

RUN chmod +x ./entrypoint.sh

ENTRYPOINT [ "./entrypoint.sh" ]
