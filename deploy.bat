@echo off
setlocal
cd /d "%~dp0"
title ShinOtel73 Landing Deploy

where git >nul 2>nul
if errorlevel 1 set "PATH=%ProgramFiles%\Git\cmd;%PATH%"

echo [1/3] Staging landing files...
git add .
if errorlevel 1 goto :failed

git diff --cached --quiet
if errorlevel 1 (
    echo [2/3] Committing changes...
    git commit -m "Update landing"
    if errorlevel 1 goto :failed
) else (
    echo [2/3] No file changes to commit. Pushing current main...
)

echo [3/3] Pushing to origin main...
git push origin main
if errorlevel 1 goto :failed

echo.
echo Deploy completed. GitHub Pages: https://alexpaa-create.github.io/shin-otel73/
if /I not "%~1"=="--no-pause" pause
exit /b 0

:failed
echo.
echo Deploy failed. Check the Git error above.
if /I not "%~1"=="--no-pause" pause
exit /b 1
