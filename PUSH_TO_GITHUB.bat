@echo off
cd /d "%~dp0"
echo ==============================================
echo Pushing Sentinel AI IDS to GitHub...
echo ==============================================

if not exist .git (
    echo [INFO] Initializing new Git repository...
    git init
) else (
    echo [INFO] Git repository already exists.
)

echo [INFO] Adding files...
git add .

echo [INFO] Committing changes...
git commit -m "Final Deployment: Sentinel AI System"

echo [INFO] Setting branch to main...
git branch -M main

echo [INFO] Configuring remote origin...
git remote remove origin >nul 2>&1
git remote add origin https://github.com/SohomeKIKI/Sentinal-AI-IDS.git

echo [INFO] Pushing to GitHub...
echo.
echo NOTE: If this pauses, it is waiting for you to sign in to GitHub in a browser window or enter credentials.
echo.
git push -u origin main

echo.
echo ==============================================
echo                 DONE!
echo ==============================================
pause
