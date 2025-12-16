#!/bin/bash
# Создаем файл размером с RAM
dd if=/dev/zero of=/tmp/bigfile bs=1G count=8 2>/dev/null

# Пытаемся отправить его
curl -X POST http://localhost:8080/ \
  --data-binary @/tmp/bigfile \
  -H "Content-Type: application/octet-stream" &

# Параллельно делаем то же самое из 10 процессов
for i in {1..10}; do
  curl -X POST http://localhost:8080/upload \
    --data-binary @/tmp/bigfile &
done

