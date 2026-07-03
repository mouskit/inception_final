NAME = inception

DATA_DIR = /home/mtraore/data
DB_DIR = $(DATA_DIR)/mariadb
WP_DIR = $(DATA_DIR)/wordpress

all: setup
	docker compose -f srcs/docker-compose.yml up --build -d

setup:
	mkdir -p $(DB_DIR)
	mkdir -p $(WP_DIR)

down:
	docker compose -f srcs/docker-compose.yml down

clean: down
	docker system prune -f

fclean: down
	sudo rm -rf $(DATA_DIR)
	docker volume rm $$(docker volume ls -q) 2>/dev/null || true

bonus: setup
	docker compose -f srcs/requirements/bonus/docker-compose-bonus.yml up --build -d

bonus_down:
	docker compose -f srcs/requirements/bonus/docker-compose-bonus.yml down

bonus_clean: bonus_down
	docker system prune -f

bonus_fclean: bonus_down
	sudo rm -rf $(DATA_DIR)
	docker volume rm $$(docker volume ls -q) 2>/dev/null || true

bonus_re: bonus_fclean bonus

re: fclean all
