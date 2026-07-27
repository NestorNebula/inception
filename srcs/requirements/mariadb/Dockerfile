FROM debian:bookworm

RUN apt update && \
	apt install mariadb-server mariadb-client -y

RUN mkdir -p /run/mysqld && \
	chown mysql:mysql /run/mysqld && \
	chown mysql:mysql /var/lib/mysql

COPY ./entrypoint.sh ./entrypoint.sh

RUN chmod +x ./entrypoint.sh

ENTRYPOINT [ "./entrypoint.sh" ]
