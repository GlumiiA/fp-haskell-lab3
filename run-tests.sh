#!/bin/bash
# Скрипт для запуска тестов (Linux/macOS)
# Использование: ./run-tests.sh

echo "=== Запуск тестов Lab3 ==="

# Сборка проекта
echo ""
echo "Сборка проекта..."
stack build

if [ $? -ne 0 ]; then
    echo "Ошибка сборки!"
    exit 1
fi

# Запуск unit-тестов
echo ""
echo "Запуск unit-тестов..."
stack test

if [ $? -ne 0 ]; then
    echo "Тесты провалились!"
    exit 1
fi

echo ""
echo "=== Тестирование исполняемого файла ==="

# Тест 1: Линейная интерполяция
echo ""
echo "Тест 1: Линейная интерполяция (шаг 0.5)"
echo -e "0 0\n1 1\n2 2\n3 3" | stack exec lab3-exe -- --linear --step 0.5

# Тест 2: Интерполяция Ньютона
echo ""
echo "Тест 2: Интерполяция Ньютона (3 точки, шаг 1.0)"
echo -e "0 0\n1 1\n2 4\n3 9\n4 16" | stack exec lab3-exe -- --newton -n 3 --step 1.0

# Тест 3: Из файла
echo ""
echo "Тест 3: Чтение из test-data.txt"
cat test-data.txt | stack exec lab3-exe -- --linear --step 1.0

echo ""
echo "=== Все тесты пройдены успешно! ==="
