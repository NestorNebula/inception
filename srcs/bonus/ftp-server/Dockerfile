FROM debian:bookworm

RUN apt update && \
	apt install -y vsftpd db-util

RUN mkdir -p /home/vsftpd && \
	mkdir -p /var/run/vsftpd/empty

COPY ./vsftpd.conf /etc/vsftpd/
COPY ./pam.conf /etc/pam.d/vsftpd
COPY ./entrypoint.sh ./entrypoint.sh

ARG USER_ID
ARG GROUP_ID

RUN groupmod -g ${GROUP_ID} ftp && \
	usermod -u ${USER_ID} ftp

RUN chmod +x ./entrypoint.sh

ENTRYPOINT [ "./entrypoint.sh" ]
