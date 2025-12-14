#!/bin/bash

# Перевірка наявності аргументу
if [ -z "$1" ]; then
    echo "Використання: $0 <файл_журналу>"
    exit 1
fi

LOG_FILE=$1

# Перевірка існування файлу
if [ ! -f "$LOG_FILE" ]; then
    echo "Помилка: Файл '$LOG_FILE' не знайдено."
    exit 1
fi

# 1. Рахуємо кількість унікальних IP
# awk '{print $1}' бере першу колонку (IP)
# sort | uniq залишає лише унікальні
# wc -l рахує кількість рядків
UNIQUE_IPS=$(awk '{print $1}' "$LOG_FILE" | sort | uniq | wc -l)

# 2. Шукаємо найпопулярніший ресурс
# awk '{print $7}' бере сьому колонку (URL ресурсу)
# uniq -c рахує кількість повторів
# sort -nr сортує за кількістю (від найбільшого)
# head -n 1 бере перший рядок (переможця)
# awk '{print $2}' залишає тільки назву ресурсу (відкидає число кількості)
TOP_RESOURCE=$(awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 1 | awk '{print $2}')

echo "Кількість унікальних IP: $UNIQUE_IPS"
echo "Найпопулярніший ресурс: $TOP_RESOURCE"
