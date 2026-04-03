# AGENTS.md

## Cursor Cloud specific instructions

This is a proof-of-concept hot-reload file sync tool for Google Cloud Run. It consists of two Node.js services:

- **applet** (Next.js 14 dev server, port 3000): The demo web app with hot-reload.
- **file_handler** (Express.js API, port 8000): Receives `POST /sync` requests with base64-encoded file contents and writes them to the filesystem.

### Running services locally

Start each service in its own terminal:

```bash
cd file_handler && PORT=8000 npm start
cd applet && PORT=3000 npm run dev
```

Nginx (port 8080) is only needed for Docker/Cloud Run deployment, not for local development.

### Linting

Run `npm run lint` from `applet/`. ESLint 8 and `eslint-config-next@14.2.3` are required as devDependencies (installed via `npm install` in `applet/`). The `.eslintrc.json` in `applet/` configures `next/core-web-vitals`.

### Testing the file sync

Use curl to test the file_handler sync endpoint:

```bash
curl -X POST http://localhost:8000/sync \
  -H "Content-Type: application/json" \
  -d '[{"path": "/tmp/test.txt", "status": "modified", "content": "'$(echo "test" | base64 -w 0)'"}]'
```

### Notes

- No databases or external services are required for local development.
- Node.js 22 is used (matches Dockerfile).
- The `file_handler` has no automated tests (`npm test` just exits with an error message).
- The `applet` has no automated tests beyond linting.
