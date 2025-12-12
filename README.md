# Лабораторная работа №3: Интерполяция в функциональном стиле

[![Haskell CI](https://github.com/GlumiiA/fp-haskell-lab3/actions/workflows/ci.yml/badge.svg)](https://github.com/GlumiiA/fp-haskell-lab3/actions/workflows/ci.yml)

**Ибрагимова Айгуль P3311 408675**

## Описание

Программа для потоковой интерполяции данных с поддержкой различных методов:
- Линейная интерполяция (по двум точкам)
- Интерполяция многочленом Ньютона (по N точкам)

## Quick Start

### Сборка и тестирование

```bash
# Установка зависимостей и сборка
stack build

# Запуск тестов
stack test

# Запуск с тестовыми данными (Windows PowerShell)
"0 0`n1 1`n2 2`n3 3" | stack exec lab3-exe -- --linear --step 0.7

# Запуск с тестовыми данными (Linux/macOS)
echo -e "0 0\n1 1\n2 2\n3 3" | stack exec lab3-exe -- --linear --step 0.7
```

**Или используйте готовый скрипт:**
```bash
# Windows
.\run-tests.ps1

# Linux/macOS
./run-tests.sh
```

📖 **Документация:**
- 🚀 [QUICKSTART.md](QUICKSTART.md) - быстрый старт
- 🧪 [TESTING.md](TESTING.md) - полное руководство по тестированию
- 💡 [EXAMPLES.md](EXAMPLES.md) - примеры использования

## Требования к разработанному ПО

### Функциональные требования
1. Обязательная реализация линейной интерполяции
2. Настройки алгоритма через аргументы командной строки:
   - Выбор методов интерполяции (`--linear`, `--newton -n N`)
   - Частота дискретизации (`--step VALUE`)
3. Входные данные в текстовом CSV-подобном формате (`x;y` или `x\ty`)
4. Данные должны быть отсортированы по возрастанию x
5. Потоковый режим работы (ввод → обработка → вывод)

### Нефункциональные требования
- Функциональный стиль программирования
- Разделение ввода/вывода от алгоритмов
- Использование идиоматичного Haskell-кода
- Ленивые вычисления для потоковой обработки

## Алгоритмы интерполяции

### 1. Линейная интерполяция

Линейная интерполяция использует два соседних узла для построения линейного полинома:

$$y = y_1 + \frac{y_2 - y_1}{x_2 - x_1}(x - x_1)$$

где $(x_1, y_1)$ и $(x_2, y_2)$ — соседние узловые точки.

**Преимущества:**
- Простота реализации
- Малое количество вычислений
- Всегда устойчива

**Недостатки:**
- Низкая точность
- Разрывы производной в узлах

### 2. Интерполяционный многочлен Ньютона

Многочлен Ньютона строится с использованием разделённых разностей:

$$P_n(x) = f[x_0] + f[x_0,x_1](x-x_0) + f[x_0,x_1,x_2](x-x_0)(x-x_1) + ...$$

где $f[x_0,...,x_k]$ — разделённые разности k-го порядка.

**Преимущества:**
- Высокая точность
- Гладкая кривая
- Легко добавлять новые узлы

**Недостатки:**
- Больше вычислений
- Возможные осцилляции при большом количестве узлов

## Сборка и запуск

### Установка зависимостей

```bash
stack setup
stack build
```

### Запуск программы

#### Линейная интерполяция
```bash
stack exec lab3-exe -- --linear --step 0.7
```

#### Интерполяция Ньютона
```bash
stack exec lab3-exe -- --newton -n 4 --step 0.5
```

#### Несколько методов одновременно
```bash
stack exec lab3-exe -- --linear --newton -n 3 --step 0.5
```

## Формат данных

### Входные данные

Данные подаются на стандартный ввод (stdin) в формате:
```
x1;y1
x2;y2
x3;y3
...
```

**Поддерживаемые разделители:** `;` (точка с запятой), `\t` (табуляция), пробел

**Требования:**
- Данные должны быть отсортированы по возрастанию x
- Каждая строка содержит одну точку
- Числа в формате с плавающей точкой

### Выходные данные

Результаты выводятся на стандартный вывод (stdout) в формате:
```
method_name: x y
```

Где:
- `method_name` — название метода (`linear` или `newton`)
- `x` — координата x интерполированной точки
- `y` — вычисленное значение функции

## Примеры использования

### Пример 1: Простая линейная интерполяция

**Ввод:**
```bash
echo -e "0 0\n1 1\n2 2\n3 3" | stack exec lab3-exe -- --linear --step 0.7
```

**Вывод:**
```
linear: 0 0
linear: 0.7 0.7
linear: 1.4 1.4
linear: 2.1 2.1
linear: 2.8 2.8
```

### Пример 2: Интерполяция квадратичной функции

**Ввод:**
```bash
echo -e "0 0\n1 1\n2 4\n3 9\n4 16" | stack exec lab3-exe -- --newton -n 3 --step 0.5
```

### Пример 3: Чтение из файла

Создайте файл `data.txt`:
```
0.0;0.0
1.0;1.0
2.0;4.0
3.0;9.0
4.0;16.0
```

Запустите:
```bash
stack exec lab3-exe -- --linear --step 0.5 < data.txt
```

### Пример 4: Использование pipe

```bash
cat data.txt | stack exec lab3-exe -- --newton -n 4 --step 0.25
```

## Архитектура приложения

Приложение состоит из следующих модулей:

```
┌─────────────────────────┐
│ Parser (аргументы CLI)  │
└───────────┬─────────────┘
            │
            v
┌─────────────────────────┐
│ Parser (входные данные) │
└───────────┬─────────────┘
            │
            │ поток точек
            v
┌─────────────────────────┐      ┌──────────────────────┐
│ Interpolation           │<─────│ Generator            │
│ (алгоритмы)             │      │ (генерация x-точек)  │
└───────────┬─────────────┘      └──────────────────────┘
            │
            │ интерполированные точки
            v
┌─────────────────────────┐
│ Output                  │
│ (форматирование)        │
└─────────────────────────┘
```

### Описание модулей

#### `Types.hs`
Определяет основные типы данных:
- `Point` — точка на плоскости (x, y)
- `InterpolationMethod` — метод интерполяции
- `Config` — конфигурация приложения

#### `Parser.hs`
Парсинг входных данных:
- `parseArgs` — парсинг аргументов командной строки
- `parsePoint` — парсинг строки с точкой
- `parseInput` — парсинг всего потока

#### `Interpolation.hs`
Реализация алгоритмов интерполяции:
- `linearInterpolate` — линейная интерполяция
- `newtonInterpolate` — интерполяция многочленом Ньютона
- Вспомогательные функции для вычислений

#### `Generator.hs`
Генерация точек для интерполяции:
- `generatePoints` — генерация последовательности с заданным шагом

#### `Output.hs`
Форматирование и вывод результатов:
- `formatOutput` — форматирование одной точки
- `printResults` — вывод списка результатов

#### `Main.hs`
Главный модуль приложения:
- Координация работы всех модулей
- Потоковая обработка ввода
- Управление состоянием

## Потоковый режим работы

Программа работает в потоковом режиме, обрабатывая данные по мере поступления:

### Схема работы скользящего окна

```
Входные точки:  o o o o o o . . x x x
                  x x x . . o . . x x x
                    x x x . . o . . x x x
                      x x x . . o . . x x x
                        x x x . . o . . x x x
                          x x x . . o . . x x x
                            x x x . . o o o o o o EOF
```

Где:
- `o` — вычисленные точки (выводятся)
- `.` — точки, используемые для расчёта
- `x` — точки, не участвующие в текущем расчёте

### Особенности реализации

1. **Первое окно**: интерполируются все точки в диапазоне
2. **Скользящие окна**: интерполируется одна центральная точка
3. **Последнее окно**: интерполируются оставшиеся точки

## Ключевые элементы реализации

### Линейная интерполяция

```haskell
linearInterpolate :: [Point] -> Double -> Maybe Double
linearInterpolate pts x = 
  case findSegment pts x of
    Nothing -> Nothing
    Just (p1, p2) -> Just $ interpolateLinear p1 p2 x

interpolateLinear :: Point -> Point -> Double -> Double
interpolateLinear (Point x1 y1) (Point x2 y2) x =
  y1 + (y2 - y1) * (x - x1) / (x2 - x1)
```

### Интерполяция Ньютона

```haskell
newtonPolynomial :: [Point] -> Double -> Double
newtonPolynomial pts x = 
  let xs = map pointX pts
      ys = map pointY pts
      coeffs = dividedDifferences ys xs
  in evaluateNewton coeffs xs x

dividedDifferences :: [Double] -> [Double] -> [Double]
dividedDifferences ys xs = 
  -- Вычисление разделённых разностей
  ...
```

### Потоковая обработка

```haskell
processLines :: Config -> [Point] -> Int -> IO ()
processLines cfg accPoints lastOutput = do
  eof <- isEOF
  if eof
    then processFinalWindow cfg accPoints
    else do
      line <- getLine
      case parsePoint line of
        Right point -> do
          let newPoints = accPoints ++ [point]
          processIncremental cfg accPoints newPoints
          processLines cfg newPoints newLastOutput
```

## Тестирование

### Запуск тестов

```bash
stack test
```

### Типы тестов

1. **Unit-тесты (HUnit)**:
   - Тестирование парсера
   - Тестирование алгоритмов интерполяции
   - Тестирование генератора точек

2. **Интеграционные тесты**:
   - Тестирование полного цикла работы
   - Проверка корректности выходных данных

### Примеры тестов

```haskell
testLinearInterpolation :: Test
testLinearInterpolation = TestCase $ do
  let p1 = Point 0.0 0.0
      p2 = Point 1.0 1.0
      result = linearInterpolate [p1, p2] 0.5
  assertEqual "Linear at 0.5" (Just 0.5) result
```

## Использованные приёмы программирования

### 1. Функциональный подход

Вся логика реализована через чистые функции без побочных эффектов:

```haskell
interpolate :: InterpolationMethod -> [Point] -> Double -> Maybe Double
```

### 2. Ленивые вычисления

Haskell использует ленивые вычисления для эффективной потоковой обработки:

```haskell
generatePoints :: Double -> Double -> Double -> [Double]
generatePoints start end step = 
  takeWhile (<= end) $ iterate (+ step) start
```

### 3. Монады для работы с IO

Безопасная работа с вводом-выводом через монаду IO:

```haskell
main :: IO ()
main = do
  args <- getArgs
  case parseArgs args of
    Right cfg -> runInterpolation cfg
```

### 4. Типобезопасность

Строгая типизация предотвращает ошибки на этапе компиляции:

```haskell
data InterpolationMethod 
  = Linear 
  | Newton Int
```

### 5. Композиция функций

Сложная логика строится из простых функций:

```haskell
processStream = concatMap processMethod . cfgMethods
```

### 6. Pattern Matching

Удобная работа с различными случаями:

```haskell
interpolate Linear pts x = linearInterpolate pts x
interpolate (Newton n) pts x = newtonInterpolate n pts x
```

## Выводы

### Преимущества функционального подхода

1. **Модульность**: каждая функция решает одну задачу
2. **Тестируемость**: чистые функции легко тестировать
3. **Переиспользование**: функции можно комбинировать
4. **Безопасность**: строгая типизация предотвращает ошибки

### Особенности Haskell

1. **Ленивость**: позволяет работать с бесконечными потоками
2. **Монады**: безопасная работа с побочными эффектами
3. **Система типов**: мощная система типов выявляет ошибки
4. **Иммутабельность**: данные не изменяются, что упрощает отладку

### Сложности реализации

1. **Потоковая обработка**: требует аккуратной работы с состоянием
2. **Производительность**: нужно учитывать ленивость
3. **Работа с IO**: монады требуют понимания

### Возможные улучшения

1. Добавить сплайн-интерполяцию
2. Оптимизировать работу со скользящим окном
3. Добавить параллельную обработку нескольких методов
4. Улучшить обработку ошибок

## Литература

1. Bird R., Wadler P. "Introduction to Functional Programming"
2. Hutton G. "Programming in Haskell"
3. Бахвалов Н.С. "Численные методы"
4. Калиткин Н.Н. "Численные методы"

## Лицензия

BSD-3-Clause

## Автор

Ибрагимова Айгуль, группа P3311, ISU 408675
- Внешние детали реализации (модули Internal) не должны «протекать» в публичный API.

**Ключевые элементы реализации (минимальные комментарии)**

- Модель хранения HashMap:
  - Модуль: `src/HashMap/Internal.hs`
  - Реализация: открытая адресация в векторе (`Data.Vector`) с состояниями корзин: `Empty | Deleted | Occupied k v`.
  - Основные операции: `lookup`, `insert`, `delete`, `mapHash`, `filterHash`, `foldlHash`, `foldrHash`.
  - Поле `size` хранит количество занятых ячеек для быстрого сравнения размеров.

- Bag (multiset):
  - Модуль: `src/Bag/Internal.hs` (интерфейс в `src/Bag/API.hs`).
  - Bag — обёртка над `HashMap a Int`, где значение — счётчик вхождений.
  - Операции: `emptyBag`, `insertBag`, `deleteBag`, `countBag`, `mapBag`, `filterBag`, `foldlBag`, `foldrBag`.
  - Моноид: реализованы `memptyM`/`mappendM` (локальная сигнатура `MyMonoid`) и стандартные экземпляры `Semigroup`/`Monoid` (`<>`/`mempty`) для `Bag`.
  - Экземпляр `Eq (Bag a)` реализован через сравнение размеров и затем проверку соответствия счётчиков через `lookup` — эффективный (не приводит к спискам и сортировке).

- API-модули:
  - `src/HashMap/API.hs` и `src/Bag/API.hs` содержат классы и функции, которые экспортируются пользователю.
 
  **Примеры кода (кратко)**

  ```haskell
  -- Представление HashMap (внутренне)
  data Bucket k v = Empty | Deleted | Occupied k v
  data HashMap k v = HM { buckets :: Vector (Bucket k v), size :: Int }

  emptyH :: HashMap k v
  lookupH :: (Eq k, Hashable k) => k -> HashMap k v -> Maybe v
  insertH :: (Eq k, Hashable k) => k -> v -> HashMap k v -> HashMap k v
  deleteH :: (Eq k, Hashable k) => k -> HashMap k v -> HashMap k v
  ```

  ```haskell
  -- Bag как оболочка над HashMap
  newtype Bag a = Bag { getBag :: HashMap a Int }

  emptyBag :: Bag a
  insertBag :: (Eq a, Hashable a) => a -> Bag a -> Bag a
  countBag  :: (Eq a, Hashable a) => a -> Bag a -> Int

  instance Semigroup (Bag a) where
    (<>) = mappendM

  instance Monoid (Bag a) where
    mempty = memptyM
  ```

  ```haskell
  -- Хэшируемый тип
  class Hashable k where
    hash :: k -> Int

  instance Hashable Int where
    hash = id
  ```

  ```haskell
  -- Пример использования
  let b = insertBag 'a' $ insertBag 'b' $ insertBag 'a' emptyBag
  countBag 'a' b  -- -> 2
  ```
  

**Тесты, отчёт инструмента тестирования, метрики**

- Unit-тесты (HUnit):
  - `test/Unit/BagSpec.hs` — тесты на вставку, удаление, map, filter, моноид, сравнение (6 тестов).
  - `test/Unit/HashMapSpec.hs` — тесты на insert/lookup, delete, foldl/foldr, map, filter, коллизии (6 тестов).

- Property-based тесты (QuickCheck):
  - `test/Properties/BagProp.hs` — свойства:
    1) `prop_insert_increases_count` — вставка увеличивает счётчик;
    2) `prop_totalCount_preserved_by_map` — map не меняет суммарный счёт элементов;
    3) `prop_monoid_identity` — нейтральный элемент для `mappendM` (локально);
    4) `prop_monoid_associative` — ассоциативность `mappendM` (локально);
    5) `prop_monoid_identity_std` — нейтральный элемент для `Monoid` (`<>`);
    6) `prop_monoid_associative_std` — ассоциативность `<>`.
  - `test/Properties/HashMapProp.hs` — свойства:
    1) `prop_insert_lookup` — insert затем lookup возвращает вставленное значение;
    2) `prop_map_values` — mapH корректно преобразует значения.

- Интеграция тестов:
  - Точка входа тест-сьюта: `test/Spec.hs`, который агрегирует unit и property тесты и запускается через `stack test`.

- Выводы инструментов:
  - `stack test`  — собраны и выполнены все тесты: всего 23 теста, все пройдены.
  - Форматирование: `ormolu` запущен по `src` и `test` — код приведён к единому стилю.
  - CI : workflow обновлён — CI выполняет `stack test`, `hlint` и `ormolu --mode check`.

- Метрики качества впечатлений:
  - Количество unit-тестов: 12
  - Количество property-тестов: 8
  - Общее количество тестов в прогоне: 23 — все успешно пройдены.
  - Предупреждений компилятора после правок: минимальные; проект прогнан через `ormolu` и предупреждения по неиспользуемым импортам убраны.

**Выводы и отзыв об использованных приёмах программирования**

- **Иммутабельные структуры:** реализация `HashMap` и `Bag` в неизменяемом стиле сохраняет чистоту функций, упрощает тестирование и рассуждение о состоянии программы.
- **Простая модель для Bag:** представление `Bag` как `HashMap a Int` — компактное и эффективное решение для мультисета: счётчики во внутренних значениях избавляют от лишних преобразований и сортировок.
- **Тестирование:** сочетание unit-тестов (HUnit) и property-тестов (QuickCheck) обеспечивает как детерминированные проверки конкретных сценариев, так и общие инварианты структуры.
- **Форматирование и линтинг:** использование `ormolu` и `hlint` поддерживает единый стиль кода и помогает находить простые ошибки/предупреждения.