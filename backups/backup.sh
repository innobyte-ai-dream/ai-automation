#!/bin/bash

# Configuration
BACKUP_DIR="/backups"
DATE=$(date +%Y%m%d_%H%M%S)
POSTGRES_CONTAINER="n8n-postgres"
DATABASE="n8n"
USER="n8n_user"

# Create backup directory
mkdir -p $BACKUP_DIR

# Database backup
echo "Creating database backup..."
docker exec $POSTGRES_CONTAINER pg_dump -U $USER -d $DATABASE > $BACKUP_DIR/n8n_db_$DATE.sql

# n8n data backup
echo "Creating n8n data backup..."
docker run --rm -v n8n-project_n8n_data:/data -v $PWD/backups:/backups alpine tar czf /backups/n8n_data_$DATE.tar.gz -C /data .

# Keep only last 7 days of backups
find $BACKUP_DIR -name "*.sql" -mtime +7 -delete
find $BACKUP_DIR -name "*.tar.gz" -mtime +7 -delete

echo "Backup completed: $DATE"
