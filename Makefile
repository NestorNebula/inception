DC = docker compose

DCF = -f srcs/docker-compose.yml

ENV_FILE = ./srcs/.env

ENV_KEYS = DB_NAME DOMAIN_NAME WP_TITLE USER_ID GROUP_ID

SECRETS_DIR = ./secrets

SECRETS_FILES = db_admin.txt \
				db_admin_password.txt \
				db_root_password.txt \
				ftp_password.txt \
				ftp_user.txt \
				wp_admin.txt \
				wp_admin_email.txt \
				wp_admin_password.txt \
				wp_user.txt \
				wp_user_email.txt \
				wp_user_password.txt \

VOLUMES_DIR = $(HOME)/data
DB_VOLUME= $(VOLUMES_DIR)/db_data
WP_VOLUME= $(VOLUMES_DIR)/wp_data
STATIC_WS_VOLUME = $(VOLUMES_DIR)/static_ws_data
ADMINER_VOLUME = $(VOLUMES_DIR)/adminer_data

all: setup
	@$(call check_requirements)
	@$(MAKE) up

build:
	$(DC) $(DCF) build $(ARGS)

up:
	$(DC) $(DCF) up -d --build $(ARGS)

start:
	$(DC) $(DCF) start $(ARGS)

stop:
	$(DC) $(DCF) stop $(ARGS)

down:
	$(DC) $(DCF) down --remove-orphans $(ARGS)

logs:
	$(DC) $(DCF) logs -f

clean:
	@$(MAKE) down

fclean:
	$(DC) $(DCF) down --remove-orphans --rmi="all" --volumes
	@$(call remove_volume,$(DB_VOLUME))
	@$(call remove_volume,$(WP_VOLUME))
	@$(call remove_volume,$(STATIC_WS_VOLUME))
	@$(call remove_volume,$(ADMINER_VOLUME))
	rm -rf $(ENV_FILE) $(SECRETS_DIR)

re: fclean all

setup:
	@$(call setup_env)
	@$(call setup_volume,$(DB_VOLUME))
	@$(call setup_volume,$(WP_VOLUME))
	@$(call setup_volume,$(STATIC_WS_VOLUME))
	@$(call setup_volume,$(ADMINER_VOLUME))

define check_requirements
	if ! command -v docker >/dev/null 2>&1; then\
		echo "docker not installed.";\
		exit 1;\
	fi
	if ! docker compose version >/dev/null 2>&1; then\
		echo "docker compose not installed.";\
		exit 1;\
	fi
	if ! docker info >/dev/null 2>&1; then\
		echo "docker service not running."\
		exit 1;\
	fi
	if [ ! -f $(ENV_FILE) ] || [ ! -d $(SECRETS_DIR) ]; then\
		echo "Secrets files not available.";\
		exit 1;\
	fi
	for file in $(SECRETS_FILES); do\
		if [ ! -f "$(SECRETS_DIR)/$$file" ]; then\
			echo "Missing secret file: $(SECRETS_DIR)/$$file";\
			exit 1;\
		fi;\
	done
	for key in $(ENV_KEYS); do\
		if ! grep "^$$key=" $(ENV_FILE) >/dev/null 2>&1; then\
			echo "Missing environment variable: $$key";\
			exit 1;\
		fi;\
	done
	$(eval DOMAIN_NAME = ""$(shell grep DOMAIN_NAME= ${ENV_FILE} | sed "s/DOMAIN_NAME=//"))
	if [ -z $(DOMAIN_NAME) ]; then\
		echo "Domain name not found in .env file.";\
		exit 1;\
	fi
	if [ ! "$(shell grep $(DOMAIN_NAME) /etc/hosts)" ]; then\
		echo "DOMAIN_NAME not set in /etc/hosts.";\
		exit 1;\
	fi
endef

define setup_volume
	if [ ! -d "$(1)" ]; then\
		rm -rf "$(1)";\
		mkdir -p "$(1)";\
	fi
endef

define remove_volume
	if [ -w "$(VOLUMES_DIR)" ] && [ -w "$(1)" ]; then\
		rm -rf "$(1)";\
	fi
endef

define setup_env
	$(eval $(shell test -f ~/.env && cp ~/.env ./srcs/.env))
	$(eval $(shell test -f ~/.env && cp -r ~/secrets ./secrets))
endef

.PHONY: all build up start stop down logs clean fclean re setup
