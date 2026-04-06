# File Handler API Actions Summary

## Endpoint

- **Method:** `POST`
- **Path:** `/sync`
- **Content-Type:** `application/json`

## Request Body Shape

The API expects a JSON array of file action objects:

```json
[
  {
    "path": "/absolute/or/container/path/to/file",
    "status": "modified",
    "content": "<base64-encoded-file-content>"
  },
  {
    "path": "/absolute/or/container/path/to/file",
    "status": "deleted"
  }
]
```

Each object contains:

- `path` (string): target file path to update or remove
- `status` (string): action type (`modified` or `deleted`)
- `content` (string, required for `modified`): file content encoded as base64

## Supported Actions

| Action (`status`) | Behavior |
| --- | --- |
| `modified` | Decodes `content` from base64, creates parent directories if needed, then writes the file at `path`. |
| `deleted` | Deletes the file at `path`. |

## Processing Model

- The service accepts multiple file actions in one request.
- Actions are executed concurrently.
- If all actions succeed, the request succeeds.
- If any action fails, the whole request returns an error.

## Responses

- **200 OK**: `Files synced successfully.`
- **500 Internal Server Error**: `Error syncing files.`

## Notes

- `deleted` operations fail if the target file does not exist.
- Paths are used as provided by the client, so callers should send safe, intended paths.
