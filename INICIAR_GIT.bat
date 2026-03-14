@echo off
chcp 65001 > nul
echo.
echo ================================================
echo   ESTOMA MVP - Push para GitHub
echo   github.com/denis-hashimoto74/estoma-mvp
echo ================================================
echo.

cd /d "C:\Users\User\0_PROJETOS\ESTOMA_MVP\estoma-mvp-kit"

git --version > nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Git nao encontrado.
    echo Baixe em: https://git-scm.com/download/win
    pause
    exit /b 1
)
echo [OK] Git encontrado.

if exist "{docs,db,prompts}" (
    rmdir /s /q "{docs,db,prompts}"
    echo [OK] Pasta com nome incorreto removida.
)

git init
git branch -M main
git config user.email "denis.hashimoto@gmail.com"
git config user.name "Denis Hashimoto"

git add .
echo [OK] Arquivos adicionados.

git commit -m "docs: initial estoma mvp kit - schema, rls policies, docs, prompts and architecture"
echo [OK] Commit criado.

git remote remove origin 2>nul
git remote add origin https://github.com/denis-hashimoto74/estoma-mvp.git
echo [OK] Repositorio remoto configurado.

echo.
echo Enviando para o GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ================================================
    echo   SUCESSO! Acesse:
    echo   github.com/denis-hashimoto74/estoma-mvp
    echo ================================================
) else (
    echo.
    echo [ERRO] Falha no push.
    echo.
    echo Solucao: instale o GitHub CLI em https://cli.github.com
    echo Depois execute no terminal: gh auth login
    echo E rode este script novamente.
)

pause
