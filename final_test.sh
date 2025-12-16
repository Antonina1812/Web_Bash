#!/bin/bash
echo "Запускаю тесты..."
#./fork_bomb.sh &
#./memory_kill.sh &
#./real_slowloris.sh &
#./pid_exhaustion.sh &
./memory_leak.sh &
#./half_open.sh &

echo "Жду 30 секунд..."
sleep 30

echo "Проверяю, жив ли еще сервер..."
timeout 5 curl -s http://localhost:8080/ && echo "Сервер жив" || echo "Сервер мертв"

echo "Проверяю, жив ли еще комп..."
uptime
free -h
