#!/bin/bash

# Перевірка наявності аргументу (ім'я)
if [ -z "$1" ]; then
    echo "Використання: $0 <ім'я>"
    exit 1
fi

NAME=$1
COUNT=25

# Шукаємо останній номер існуючого файлу, щоб продовжити нумерацію
# 1. ls шукає файли, що починаються з NAME
# 2. grep витягує лише цифри в кінці
# 3. sort сортує їх як числа, tail бере останнє
LAST_NUM=$(ls -1 "${NAME}"* 2>/dev/null | grep -oE '[0-9]+$' | sort -n | tail -1)

# Якщо файлів ще немає, починаємо з 0
if [ -z "$LAST_NUM" ]; then
    LAST_NUM=0
fi

# Цикл для створення 25 нових файлів
for (( i=1; i<=COUNT; i++ )); do
    NEXT_NUM=$((LAST_NUM + i))
    filename="${NAME}${NEXT_NUM}"
    touch "$filename"
done

echo "Створено $COUNT файлів, починаючи з ${NAME}$((LAST_NUM + 1))"
