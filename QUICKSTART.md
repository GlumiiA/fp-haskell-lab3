# 🚀 Быстрый старт - Тестирование

## Запуск тестов (выберите способ)

### ✅ Способ 1: Используйте готовый скрипт (проще всего)

**Windows:**
```powershell
.\run-tests.ps1
```

**Linux/macOS:**
```bash
chmod +x run-tests.sh
./run-tests.sh
```

### ✅ Способ 2: Вручную через stack

```bash
# 1. Собрать проект
stack build

# 2. Запустить тесты
stack test

# 3. Протестировать программу
# Windows PowerShell:
"0 0`n1 1`n2 2`n3 3" | stack exec lab3-exe -- --linear --step 0.7

# Linux/macOS:
echo -e "0 0\n1 1\n2 2\n3 3" | stack exec lab3-exe -- --linear --step 0.7
```

## Что делает каждая команда?

| Команда | Что делает |
|---------|-----------|
| `stack build` | Собирает проект и все зависимости |
| `stack test` | Запускает unit-тесты из test/Spec.hs |
| `stack exec lab3-exe -- ARGS` | Запускает собранную программу с аргументами |

## Примеры тестирования

### 📊 Линейная интерполяция

```bash
# Создаем точки 0,0 -> 1,1 -> 2,2 -> 3,3
# Интерполируем с шагом 0.7

# Windows:
"0 0`n1 1`n2 2`n3 3" | stack exec lab3-exe -- --linear --step 0.7

# Linux/macOS:
echo -e "0 0\n1 1\n2 2\n3 3" | stack exec lab3-exe -- --linear --step 0.7
```

**Ожидаемый вывод:**
```
linear: 0 0
linear: 0.7 0.7
linear: 1.4 1.4
linear: 2.1 2.1
linear: 2.8 2.8
```

### 📈 Интерполяция Ньютона

```bash
# Квадратичная функция: y = x²
# Точки: (0,0), (1,1), (2,4), (3,9), (4,16)

# Windows:
"0 0`n1 1`n2 4`n3 9`n4 16" | stack exec lab3-exe -- --newton -n 3 --step 1.0

# Linux/macOS:
echo -e "0 0\n1 1\n2 4\n3 9\n4 16" | stack exec lab3-exe -- --newton -n 3 --step 1.0
```

### 📁 Из файла

```bash
# test-data.txt уже содержит тестовые данные
stack exec lab3-exe -- --linear --step 0.5 < test-data.txt
```

## Если что-то пошло не так

### Ошибка: "Could not find module"
```bash
stack clean
stack build
```

### Ошибка: "No executables found"
```bash
stack clean --full
stack setup
stack build
```

### Хочу пересобрать всё с нуля
```bash
# Удаляем всё
rm -rf .stack-work

# Собираем заново
stack setup
stack build
stack test
```

## GitHub CI

✅ CI автоматически запускается при push/PR  
✅ Проверяет сборку, тесты и lint  
✅ Статус виден в Actions на GitHub  

Замените в README.md:
```
OWNER/REPO → ваш_username/lab3
```

## Полезные команды

```bash
# Запуск с автообновлением
stack test --file-watch

# REPL для отладки
stack ghci

# Проверка кода (линтер)
stack exec -- hlint src app test

# Документация
stack haddock
```

## 📚 Больше информации

- [TESTING.md](TESTING.md) - полное руководство по тестированию
- [EXAMPLES.md](EXAMPLES.md) - примеры использования
- [README.md](README.md) - полная документация

---

**Быстрая проверка: работает ли всё?**

```bash
stack build && stack test
```

Если увидели `Test suite lab3-test passed` — всё ОК! ✅
