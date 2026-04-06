## Overview

This is a proof of concept app that shows how one can automatically sync local file changes and see it hot reload on
their Cloud Run app.

## Architecture

```mermaid
graph TD
    subgraph "User's Browser/CLI"
        A[User]
    end

    subgraph "Container (Listening on \:8080)"
        B[Nginx]

        subgraph "Backend Services (Internal)"
            C[file_handler on :8000]
            D[applet on :3000]
            C -- Updates Source for Hot Reload--> D
        end
    end

    A -- "HTTP Request on :8080" --> B
    B -- "Proxies /sync requests" --> C
    B -- "Proxies all other requests" --> D
```

### API Traffic Split (ASCII)

```text
                      HTTP :8080
                +--------------------+
                |   User (CLI/Browser) |
                +----------+---------+
                           |
                           v
                +--------------------+
                |       Nginx        |
                +----+-----------+---+
                     |           |
       path == /sync |           | path != /sync
                     v           v
        +------------------+  +------------------+
        | file_handler:8000|  |   applet:3000    |
        +------------------+  +------------------+
```

## Deploy The app

```bash
$ gcloud beta run deploy hot-reload --source . \
  --region us-central1 --max 1 --no-cpu-throttling --memory 1Gi --cpu 1
```


## Change a file and sync it to the container
```bash
# First, change the ./applet/app/api/hello/route.js file
$ curl -X POST http://localhost:8080/sync \
   -H "Content-Type: application/json" \
   -d '[{"path": "/app/applet/app/api/hello/route.js", "status": "modified", "content": "'$(base64 -w 0 ./applet/app/api/hello/route.js)'"}]'

# Alternatively, use the attached sync.sh script as a shortcut
$ sh sync.sh applet/app/api/hello/route.js

$ curl -X POST http://localhost:8080/sync \
   -H "Content-Type: application/json" \
   -d '[{"path": "/app/applet/app/page.js", "status": "modified", "content": "'$(base64 -w 0 ./applet/app/page.js)'"}]'

# To delete a file
$ curl -X POST http://localhost:8080/sync \
   -H "Content-Type: application/json" \
   -d '[{"path": "/app/applet/app/unwanted-file.js", "status": "deleted"}]'

# Alternatively, use the attached delete.sh script as a shortcut
$ sh delete.sh applet/app/api/hello/route.js
```
