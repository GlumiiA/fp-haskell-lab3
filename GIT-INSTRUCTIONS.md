# 🚀 Инструкция по push в GitHub

## Вариант 1: Копируйте и выполняйте команды по одной

### Шаг 1: Проверьте текущие remote
```powershell
git remote -v
```

### Шаг 2: Добавьте или обновите origin
```powershell
# Если origin еще не добавлен:
git remote add origin https://github.com/GlumiiA/fp-haskell-lab3.git

# Если origin уже существует:
git remote set-url origin https://github.com/GlumiiA/fp-haskell-lab3.git
```

### Шаг 3: Проверьте статус
```powershell
git status
```

### Шаг 4: Добавьте все изменения
```powershell
git add .
```

### Шаг 5: Создайте коммит
```powershell
git commit -m "feat: implement interpolation lab3 with streaming support"
```

### Шаг 6: Push в main
```powershell
# Если ветка называется main:
git push -u origin main

# Если ветка называется master:
git push -u origin master

# Проверить текущую ветку:
git branch --show-current
```

---

## Вариант 2: Все команды одной строкой (после Шага 2)

```powershell
git add . ; git commit -m "feat: implement interpolation lab3" ; git push -u origin main
```

---

## Если возникли проблемы

### Проблема: "fatal: remote origin already exists"
```powershell
git remote set-url origin https://github.com/GlumiiA/fp-haskell-lab3.git
```

### Проблема: "rejected" или "non-fast-forward"
```powershell
# Вариант 1: Получить изменения и слить
git pull origin main --rebase

# Вариант 2: Форсированный push (ОСТОРОЖНО!)
git push -u origin main --force
```

### Проблема: Аутентификация
Если GitHub запрашивает пароль:
1. Используйте **Personal Access Token** вместо пароля
2. Создайте токен: https://github.com/settings/tokens
3. Или используйте **GitHub CLI**: `gh auth login`

### Проблема: Репозиторий не существует
1. Проверьте URL: https://github.com/GlumiiA/fp-haskell-lab3
2. Убедитесь, что репозиторий создан на GitHub
3. Проверьте права доступа

---

## После успешного push

✅ Ваш код будет на: https://github.com/GlumiiA/fp-haskell-lab3

✅ CI/CD запустится автоматически: https://github.com/GlumiiA/fp-haskell-lab3/actions

✅ Badge в README покажет статус сборки

---

## Быстрая проверка

После push выполните:
```powershell
git log --oneline -5
git remote -v
```

Вы должны увидеть ваши коммиты и правильный origin.

---

## Полезные команды

```powershell
# Посмотреть историю коммитов
git log --oneline --graph --all -10

# Посмотреть изменения
git diff

# Посмотреть статус
git status -sb

# Посмотреть remote
git remote show origin
```
