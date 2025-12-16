#!/bin/bash

PORT=8080
LOG_FILE="server.log"

log() {
	echo "[$(date)] $1" | tee -a "$LOG_FILE"
}

log "Starting HTTP server on port $PORT"

while true; do
	nc -l -p $PORT -q 0 <<EOF
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8
Connection: close

<html>
<head><title>Bash Web Server</title></head>
<body>
	<h1>Server robit ura</h1>
	<p>Time: $(date)</p>
</body>
<html>
EOF

	log "Request handled"
done
