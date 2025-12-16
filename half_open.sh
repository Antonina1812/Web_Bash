#!/bin/bash
# Открываем соединения и не закрываем их
for i in {1..65535}; do
  timeout 0.001 nc -z localhost 8080 &
  echo -n "."
  if (( i % 1000 == 0 )); then
    echo " $i соединений"
  fi
done

# Ждем, пока исчерпаются все дескрипторы
sleep 10
netstat -an | grep :8080 | wc -l
