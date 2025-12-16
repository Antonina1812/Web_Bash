#!/bin/bash
# 10к запросов с уникальными данными
for i in {1..10000}; do
  curl -X POST http://localhost:8080/ \
    -H "Content-Type: application/json" \
    -d "{\"id\": \"$(uuidgen)\", \"data\": \"$(head -c 1000 /dev/urandom | base64)\"}" &
  sleep 0.001
done

# Даем время на обработку
sleep 30

# Смотрим, не сожрал ли сервер всю память
ps aux | grep -E "(node|python|java|server)" | grep -v grep
