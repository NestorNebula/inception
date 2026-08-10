FROM debian:bookworm

ARG USER_ID
ARG GROUP_ID

RUN groupadd --gid ${GROUP_ID} static_ws_user && \
	useradd --uid ${USER_ID} --gid ${GROUP_ID} --create-home static_ws_user && \
	mkdir -p /home/static_ws_user/static-website && \
	chown -R static_ws_user:static_ws_user /home/static_ws_user && \
	rm -rf /var/lib/apt/lists/*

COPY [ "./index.html", "./styles.css", "./script.js", "./github.svg", "/home/static_ws_user/files/" ]

COPY ./entrypoint.sh ./entrypoint.sh

RUN chmod +x ./entrypoint.sh

ENTRYPOINT [ "./entrypoint.sh" ]
