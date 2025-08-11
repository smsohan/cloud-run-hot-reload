#!/bin/bash

FILE_PATH="$1"
# set -x

if [ -z "$FILE_PATH" ]; then
    echo "Usage: $0 <file_path>"
    exit 1
fi

# The destination path inside the container is /app/<file_path>
DEST_PATH="/app/${FILE_PATH}"

curl -X POST http://localhost:8080/sync \
   -H "Content-Type: application/json" \
   -d '[{"path": "'"${DEST_PATH}"'", "status": "modified", "content": "'$(base64 -w 0 "${FILE_PATH}")'"}]'
