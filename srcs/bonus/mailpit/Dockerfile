FROM debian:bookworm

RUN apt update && \
	apt install -y curl wget 

COPY ./entrypoint.sh ./entrypoint.sh

RUN chmod +x ./entrypoint.sh

ENTRYPOINT [ "./entrypoint.sh" ]
