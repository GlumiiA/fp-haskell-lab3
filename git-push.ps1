# Скрипт для связи с удаленным репозиторием и push
# GitHub репозиторий: https://github.com/GlumiiA/fp-haskell-lab3.git

Write-Host "=== Настройка удаленного репозитория ===" -ForegroundColor Cyan

# Проверяем текущие remote
Write-Host "`nТекущие удаленные репозитории:" -ForegroundColor Yellow
git remote -v

# Проверяем, есть ли уже origin
$hasOrigin = git remote | Select-String "origin"

if ($hasOrigin) {
    Write-Host "`nOrigin уже существует. Обновляем URL..." -ForegroundColor Yellow
    git remote set-url origin https://github.com/GlumiiA/fp-haskell-lab3.git
} else {
    Write-Host "`nДобавляем origin..." -ForegroundColor Yellow
    git remote add origin https://github.com/GlumiiA/fp-haskell-lab3.git
}

Write-Host "`nПроверяем обновленные remote:" -ForegroundColor Yellow
git remote -v

# Проверяем статус
Write-Host "`n=== Статус git ===" -ForegroundColor Cyan
git status

# Добавляем все изменения
Write-Host "`nДобавляем изменения..." -ForegroundColor Yellow
git add .

# Проверяем, есть ли изменения для коммита
$statusOutput = git status --porcelain

if ($statusOutput) {
    Write-Host "`nСоздаем коммит..." -ForegroundColor Yellow
    git commit -m "feat: implement interpolation lab3 with streaming support

- Add linear interpolation
- Add Newton polynomial interpolation  
- Implement streaming data processing
- Add CLI argument parsing
- Add comprehensive tests
- Setup GitHub Actions CI
- Add documentation (README, TESTING, QUICKSTART, EXAMPLES)"
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Ошибка при создании коммита!" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "`nНет изменений для коммита" -ForegroundColor Green
}

# Push в main
Write-Host "`n=== Push в удаленный репозиторий ===" -ForegroundColor Cyan
Write-Host "Пушим в origin main..." -ForegroundColor Yellow

# Пробуем push, если ветка main
$currentBranch = git branch --show-current

if ($currentBranch -eq "main" -or $currentBranch -eq "master") {
    git push -u origin $currentBranch
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`n=== Успешно запушено! ===" -ForegroundColor Green
        Write-Host "`nРепозиторий: https://github.com/GlumiiA/fp-haskell-lab3" -ForegroundColor Cyan
        Write-Host "CI/CD Actions: https://github.com/GlumiiA/fp-haskell-lab3/actions" -ForegroundColor Cyan
    } else {
        Write-Host "`nОшибка при push!" -ForegroundColor Red
        Write-Host "`nВозможные причины:" -ForegroundColor Yellow
        Write-Host "1. Репозиторий не существует на GitHub" -ForegroundColor White
        Write-Host "2. Нет прав доступа (проверьте аутентификацию)" -ForegroundColor White
        Write-Host "3. Ветка уже существует с другими коммитами" -ForegroundColor White
        Write-Host "`nПопробуйте:" -ForegroundColor Yellow
        Write-Host "  git push -u origin $currentBranch --force  # (осторожно, перезапишет удаленную ветку)" -ForegroundColor White
        Write-Host "  или" -ForegroundColor White
        Write-Host "  git pull origin $currentBranch --rebase   # (получить изменения сначала)" -ForegroundColor White
        exit 1
    }
} else {
    Write-Host "Текущая ветка: $currentBranch" -ForegroundColor Yellow
    Write-Host "Пушим в origin $currentBranch..." -ForegroundColor Yellow
    git push -u origin $currentBranch
}

Write-Host "`n=== Готово! ===" -ForegroundColor Green
