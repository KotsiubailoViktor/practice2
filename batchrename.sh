#!/bin/bash

# Перевірка кількості аргументів
if [ "$#" -ne 3 ]; then
    echo "Використання: $0 <каталог> <старе_розширення> <нове_розширення>"
    exit 1
fi

DIR=$1
OLD_EXT=$2
NEW_EXT=$3

# Перевірка чи існує каталог
if [ ! -d "$DIR" ]; then
    echo "Помилка: Каталог '$DIR' не знайдено."
    exit 1
fi

# Вмикаємо опцію nullglob, щоб цикл не спрацьовував, якщо файлів немає
shopt -s nullglob

FOUND=0
# Проходимо по файлах із вказаним розширенням
for file in "$DIR"/*."$OLD_EXT"; do
    FOUND=1
    # Отримуємо ім'я файлу без шляху
    filename=$(basename "$file")
    # Відрізаємо старе розширення
    name_no_ext="${filename%.$OLD_EXT}"
    
    # Формуємо повний шлях до нового файлу
    new_file="$DIR/$name_no_ext.$NEW_EXT"
    
    # Перейменовуємо
    mv "$file" "$new_file"
    echo "Переіменовую $file на $new_file"
done

if [ $FOUND -eq 0 ]; then
    echo "Файлів з розширенням .$OLD_EXT у каталозі $DIR не знайдено."
fi
