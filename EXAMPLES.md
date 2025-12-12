# Примеры использования

## Пример 1: Линейная интерполяция
```bash
echo -e "0 0\n1 1\n2 2\n3 3" | stack exec lab3-exe -- --linear --step 0.7
```

## Пример 2: Интерполяция из файла
```bash
stack exec lab3-exe -- --linear --step 0.5 < test-data.txt
```

## Пример 3: Интерполяция Ньютона
```bash
echo -e "0 0\n1 1\n2 4\n3 9\n4 16" | stack exec lab3-exe -- --newton -n 3 --step 1.0
```

## Пример 4: Несколько методов сразу
```bash
stack exec lab3-exe -- --linear --newton -n 3 --step 0.5 < test-data.txt
```
