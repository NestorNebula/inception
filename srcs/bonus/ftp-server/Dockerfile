FROM debian:bookworm

RUN apt update && \
	apt install -y vsftpd db-util

RUN mkdir -p /home/vsftpd && \
	mkdir -p /var/run/vsftpd/empty

COPY ./vsftpd.conf /etc/vsftpd/
COPY ./pam.conf /etc/pam.d/vsftpd
COPY ./entrypoint.sh ./entrypoint.sh

RUN chmod +x ./entrypoint.sh

ENTRYPOINT [ "./entrypoint.sh" ]
