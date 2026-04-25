# Script de Publicação para GitHub
# Repositório Alvo: https://github.com/Thiagohealthdev/projeto1-fono-2601.git

Write-Host "Iniciando processo de publicação..." -ForegroundColor Cyan

# 1. Verificar se o Git está instalado
if (!(Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Erro: Git não encontrado no sistema." -ForegroundColor Red
    exit
}

# 2. Inicializar se necessário ou resetar remotos
if (!(Test-Path .git)) {
    git init
    Write-Host "Repositório Git inicializado." -ForegroundColor Green
}

# 3. Configurar/Atualizar Remoto
$remoteUrl = "https://github.com/Thiagohealthdev/projeto1-fono-2601.git"
$currentRemote = git remote get-url origin 2>$null

if ($currentRemote -ne $remoteUrl) {
    if ($currentRemote) {
        git remote remove origin
    }
    git remote add origin $remoteUrl
    Write-Host "Remoto configurado para: $remoteUrl" -ForegroundColor Green
}

# 4. Adicionar arquivos e fazer commit
git add .
$status = git status --porcelain
if ($status) {
    git commit -m "feat: setup inicial do projeto e configuração de produção"
    Write-Host "Arquivos commitados com sucesso." -ForegroundColor Green
} else {
    Write-Host "Nada para commitar." -ForegroundColor Yellow
}

# 5. Push para o GitHub
Write-Host "Enviando para o GitHub (branch main)..." -ForegroundColor Cyan
git branch -M main
git push -u origin main --force

Write-Host "Processo concluído!" -ForegroundColor Green
