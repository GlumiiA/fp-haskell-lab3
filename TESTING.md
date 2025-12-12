# Запуск тестов

## Локальный запуск тестов

### Вариант 1: Stack test (рекомендуется)

```bash
stack test
```

Эта команда:
- Соберет проект
- Соберет тесты
- Запустит все тесты
- Покажет результаты

### Вариант 2: Stack test с подробным выводом

```bash
stack test --test-arguments="--verbose"
```

### Вариант 3: Только конкретный тест

```bash
stack test lab3:lab3-test
```

## Запуск тестов с покрытием кода

```bash
stack test --coverage
```

Отчет будет в `.stack-work/install/.../hpc/`

## Быстрая пересборка и тест

```bash
stack test --fast
```

Без оптимизаций, быстрая компиляция.

## Тестирование исполняемого файла

### Линейная интерполяция

```bash
# Windows PowerShell
"0 0`n1 1`n2 2`n3 3" | stack exec lab3-exe -- --linear --step 0.7

# Linux/macOS
echo -e "0 0\n1 1\n2 2\n3 3" | stack exec lab3-exe -- --linear --step 0.7
```

### Интерполяция Ньютона

```bash
# Windows PowerShell
"0 0`n1 1`n2 4`n3 9`n4 16" | stack exec lab3-exe -- --newton -n 3 --step 1.0

# Linux/macOS
echo -e "0 0\n1 1\n2 4\n3 9\n4 16" | stack exec lab3-exe -- --newton -n 3 --step 1.0
```

### Из файла

```bash
stack exec lab3-exe -- --linear --step 0.5 < test-data.txt
```

### Несколько методов

```bash
stack exec lab3-exe -- --linear --newton -n 3 --step 0.5 < test-data.txt
```

## Проверка качества кода

### HLint (линтер)

```bash
stack exec -- hlint src app test
```

Или с отчетом:

```bash
stack exec -- hlint src app test --report=hlint-report.html
```

### Ormolu (форматирование)

Проверка:
```bash
stack exec -- ormolu --mode check src/**/*.hs app/**/*.hs test/**/*.hs
```

Автоформатирование:
```bash
stack exec -- ormolu --mode inplace src/**/*.hs app/**/*.hs test/**/*.hs
```

## Полная проверка (как в CI)

```bash
# Сборка
stack build

# Тесты
stack test

# Линтер
stack exec -- hlint src app test

# Тесты исполняемого файла (Windows PowerShell)
"0 0`n1 1`n2 2`n3 3" | stack exec lab3-exe -- --linear --step 0.5
"0 0`n1 1`n2 4`n3 9`n4 16" | stack exec lab3-exe -- --newton -n 3 --step 1.0
```

## Очистка

```bash
# Удалить артефакты сборки
stack clean

# Полная очистка (включая зависимости)
stack clean --full
```

## Интерактивная разработка

### REPL (GHCi)

```bash
stack ghci
```

В REPL:
```haskell
-- Загрузить модуль
:l src/Interpolation.hs

-- Протестировать функцию
let p1 = Point 0 0
let p2 = Point 1 1
linearInterpolate [p1, p2] 0.5

-- Перезагрузка после изменений
:r
```

### Watch mode (автоматическая пересборка)

```bash
stack test --file-watch
```

При изменении файлов автоматически пересобирается и запускаются тесты.

## Troubleshooting

### Ошибка "Could not find module"

```bash
stack clean
stack build
```

### Старые артефакты мешают

```bash
stack clean --full
stack setup
stack build
```

### Проблемы с кэшем

```bash
rm -rf .stack-work
stack build
```

## CI/CD (GitHub Actions)

CI автоматически запускается при:
- Push в ветки `main` или `master`
- Pull Request в эти ветки

CI выполняет:
1. ✅ Установку зависимостей
2. ✅ Сборку проекта
3. ✅ Запуск unit-тестов
4. ✅ Тестирование исполняемого файла
5. ✅ Проверку HLint

Статус CI можно увидеть на GitHub в разделе Actions.

## Дополнительные команды

### Показать все доступные тесты

```bash
stack test --dry-run
```

### Запуск с ограничением по времени

```bash
stack test --test-arguments="--timeout=60"
```

### Параллельный запуск тестов

```bash
stack test --test-arguments="+RTS -N4 -RTS"
```

### Генерация документации

```bash
stack haddock
```

Документация будет в `.stack-work/install/.../doc/`
