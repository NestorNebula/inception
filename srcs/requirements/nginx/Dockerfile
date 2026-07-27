FROM debian:bookworm

RUN apt update && \
	apt install nginx openssl -y

RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 -subj "/CN=nhoussie.42.fr" -keyout /etc/ssl/private/nginx-selfsigned.key -out /etc/ssl/certs/nginx-selfsigned.crt

COPY ./server.conf /etc/nginx/conf.d/*.conf

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]
