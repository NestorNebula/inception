FROM debian:bookworm

RUN apt update && \
	apt install curl wget ca-certificates -y --no-install-recommends && \
	rm -rf /var/lib/apt/lists/*

COPY ./entrypoint.sh ./entrypoint.sh

RUN chmod +x ./entrypoint.sh

ENTRYPOINT [ "./entrypoint.sh" ]
