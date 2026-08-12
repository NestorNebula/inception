FROM debian:bookworm

RUN apt update && \
	apt install curl wget ca-certificates -y --no-install-recommends && \
	wget "https://github.com/axllent/mailpit/archive/refs/tags/v1.30.7.tar.gz" -O mailpit.tar && \
	tar -xf mailpit.tar && \
	cd mailpit-1.30.7 && \
	chmod +x ./install.sh && \
	./install.sh && \
	cd .. && \
	rm -rf mailpit-1.30.7 mailpit.tar && \
	rm -rf /var/lib/apt/lists/*

CMD [ "mailpit", "--webroot", "/mailpit" ]
