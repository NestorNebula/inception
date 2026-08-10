FROM debian:bookworm

RUN apt update && \
	apt install nginx openssl -y --no-install-recommends && \
	rm -rf /var/lib/apt/lists/*

ARG DOMAIN_NAME

RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 -subj "/CN=${DOMAIN_NAME}" -keyout /etc/ssl/private/nginx-selfsigned.key -out /etc/ssl/certs/nginx-selfsigned.crt

COPY ./server.conf /etc/nginx/conf.d/server.conf

RUN sed -i "s/domain_name/${DOMAIN_NAME}/g" /etc/nginx/conf.d/server.conf

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]
