.PHONY: up down restart logs backup restore clean

# Start all services
up:
	docker-compose up -d

# Stop all services
down:
	docker-compose down

# Restart services
restart:
	docker-compose restart

# View logs
logs:
	docker-compose logs -f

# View specific service logs
logs-n8n:
	docker-compose logs -f n8n

logs-postgres:
	docker-compose logs -f postgres

# Backup
backup:
	./backups/backup.sh

# Clean everything (WARNING: This will delete all data!)
clean:
	docker-compose down -v
	docker system prune -f

# Show status
status:
	docker-compose ps

# Connect to database
db:
	docker exec -it n8n-postgres psql -U n8n_user -d n8n

# Connect to Redis
redis:
	docker exec -it n8n-redis redis-cli
