FROM debian:bookworm

RUN apt update && \
	apt install mariadb-server mariadb-client -y --no-install-recommends && \
	rm -rf /var/lib/apt/lists/*

ARG USER_ID
ARG GROUP_ID

RUN groupmod -g ${GROUP_ID} mysql && \
	usermod -u ${USER_ID} mysql

RUN mkdir -p /run/mysqld && \
	chown -R mysql:mysql /run/mysqld && \
	chown -R mysql:mysql /var/lib/mysql

COPY ./entrypoint.sh ./entrypoint.sh

RUN chmod +x ./entrypoint.sh

ENTRYPOINT [ "./entrypoint.sh" ]
