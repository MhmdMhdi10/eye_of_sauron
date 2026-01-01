#!/bin/bash

# Set the backup directory and database name
BACKUP_DIR="/home/mm10/Project/Bug_Bounty/BUG-BOUNTY/backup_20251229_182801/bugbounty"
DB_NAME="bugbounty"

# Create a temporary directory for the backup
TEMP_DIR="/tmp/mongorestore_$(date +%s)"
mkdir -p "$TEMP_DIR"

# Copy all BSON files to the temporary directory
find "$BACKUP_DIR" -name "*.bson" -exec cp {} "$TEMP_DIR/" \;
find "$BACKUP_DIR" -name "*.metadata.json" -exec cp {} "$TEMP_DIR/" \;

# Restore the database using mongorestore
docker exec -i bb-mongodb mongorestore --drop --db "$DB_NAME" --dir=/tmp/backup

# Clean up
rm -rf "$TEMP_DIR"

echo "Database restoration completed!"
