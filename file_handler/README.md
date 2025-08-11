```
POST /sync
Content-Type: application/json

[
    {
        "path": "path/to/file",
        "status": "modified",
        "content": "base-64-encoded-file"
    },
    {
        "path": "path/to/file2",
        "status": "deleted"
    }
]
```

```bash
$ echo "hello gaga" > /tmp/a.txt
$ curl -X POST http://localhost:8000/sync \
   -H "Content-Type: application/json" \
   -d '[{"path": "/tmp/b/b.txt", "status": "modified", "content": "'$(base64 -w 0 /tmp/a.txt)'"}, {"path": "/tmp/b/b2.txt", "status": "modified", "content": "'$(base64 -w 0 /tmp/a.txt)'"}]'
$ cat /tmp/b/b.txt
```

```bash
$ curl -X POST http://localhost:8000/sync \
   -H "Content-Type: application/json" \
   -d '[{"path": "/tmp/b/b.txt", "status": "deleted"}]'
```


```bash
$ curl -X POST http://localhost:8080/sync \
   -H "Content-Type: application/json" \
   -d '[{"path": "/app/applet/app/api/hello/route.js", "status": "modified", "content": "'$(base64 -w 0 ./applet/app/api/hello/route.js)'"}]'

$ curl -X POST http://localhost:8080/sync \
   -H "Content-Type: application/json" \
   -d '[{"path": "/app/applet/app/page.js", "status": "modified", "content": "'$(base64 -w 0 ./applet/app/page.js)'"}]'

```
