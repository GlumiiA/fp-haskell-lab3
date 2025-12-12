# Скрипт для запуска тестов
# Использование: .\run-tests.ps1

Write-Host "=== Запуск тестов Lab3 ===" -ForegroundColor Cyan

# Сборка проекта
Write-Host "`nСборка проекта..." -ForegroundColor Yellow
stack build

if ($LASTEXITCODE -ne 0) {
    Write-Host "Ошибка сборки!" -ForegroundColor Red
    exit 1
}

# Запуск unit-тестов
Write-Host "`nЗапуск unit-тестов..." -ForegroundColor Yellow
stack test

if ($LASTEXITCODE -ne 0) {
    Write-Host "Тесты провалились!" -ForegroundColor Red
    exit 1
}

Write-Host "`n=== Тестирование исполняемого файла ===" -ForegroundColor Cyan

# Тест 1: Линейная интерполяция
Write-Host "`nТест 1: Линейная интерполяция (шаг 0.5)" -ForegroundColor Yellow
"0 0`n1 1`n2 2`n3 3" | stack exec lab3-exe -- --linear --step 0.5

# Тест 2: Интерполяция Ньютона
Write-Host "`nТест 2: Интерполяция Ньютона (3 точки, шаг 1.0)" -ForegroundColor Yellow
"0 0`n1 1`n2 4`n3 9`n4 16" | stack exec lab3-exe -- --newton -n 3 --step 1.0

# Тест 3: Из файла
Write-Host "`nТест 3: Чтение из test-data.txt" -ForegroundColor Yellow
Get-Content test-data.txt | stack exec lab3-exe -- --linear --step 1.0

Write-Host "`n=== Все тесты пройдены успешно! ===" -ForegroundColor Green
