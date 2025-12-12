#!/bin/bash
# Скрипт для связи с удаленным репозиторием и push
# GitHub репозиторий: https://github.com/GlumiiA/fp-haskell-lab3.git

echo "=== Настройка удаленного репозитория ==="

# Проверяем текущие remote
echo ""
echo "Текущие удаленные репозитории:"
git remote -v

# Проверяем, есть ли уже origin
if git remote | grep -q "origin"; then
    echo ""
    echo "Origin уже существует. Обновляем URL..."
    git remote set-url origin https://github.com/GlumiiA/fp-haskell-lab3.git
else
    echo ""
    echo "Добавляем origin..."
    git remote add origin https://github.com/GlumiiA/fp-haskell-lab3.git
fi

echo ""
echo "Проверяем обновленные remote:"
git remote -v

# Проверяем статус
echo ""
echo "=== Статус git ==="
git status

# Добавляем все изменения
echo ""
echo "Добавляем изменения..."
git add .

# Проверяем, есть ли изменения для коммита
if [ -n "$(git status --porcelain)" ]; then
    echo ""
    echo "Создаем коммит..."
    git commit -m "feat: implement interpolation lab3 with streaming support

- Add linear interpolation
- Add Newton polynomial interpolation  
- Implement streaming data processing
- Add CLI argument parsing
- Add comprehensive tests
- Setup GitHub Actions CI
- Add documentation (README, TESTING, QUICKSTART, EXAMPLES)"
    
    if [ $? -ne 0 ]; then
        echo "Ошибка при создании коммита!"
        exit 1
    fi
else
    echo ""
    echo "Нет изменений для коммита"
fi

# Push в main/master
echo ""
echo "=== Push в удаленный репозиторий ==="
echo "Пушим в origin..."

# Получаем текущую ветку
current_branch=$(git branch --show-current)

echo "Текущая ветка: $current_branch"
git push -u origin $current_branch

if [ $? -eq 0 ]; then
    echo ""
    echo "=== Успешно запушено! ==="
    echo ""
    echo "Репозиторий: https://github.com/GlumiiA/fp-haskell-lab3"
    echo "CI/CD Actions: https://github.com/GlumiiA/fp-haskell-lab3/actions"
else
    echo ""
    echo "Ошибка при push!"
    echo ""
    echo "Возможные причины:"
    echo "1. Репозиторий не существует на GitHub"
    echo "2. Нет прав доступа (проверьте аутентификацию)"
    echo "3. Ветка уже существует с другими коммитами"
    echo ""
    echo "Попробуйте:"
    echo "  git push -u origin $current_branch --force  # (осторожно, перезапишет удаленную ветку)"
    echo "  или"
    echo "  git pull origin $current_branch --rebase   # (получить изменения сначала)"
    exit 1
fi

echo ""
echo "=== Готово! ==="
