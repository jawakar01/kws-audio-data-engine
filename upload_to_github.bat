@echo off
echo ======================================================================
echo  Uploading KWS Audio Data Engine to GitHub (Repository: kws-audio-data-engine)
echo ======================================================================
echo.

set GIT_CMD=git

echo [1/3] Checking current branch and staging changes...
%GIT_CMD% branch -M main
%GIT_CMD% add .
%GIT_CMD% commit -m "feat: complete KWS synthetic voice generation and dynamic SNR noise augmentation pipelines" >nul 2>&1

echo [2/3] Setting remote repository URL...
%GIT_CMD% remote set-url origin https://github.com/jawakar01/kws-audio-data-engine.git

echo [3/3] Pushing to GitHub (main branch)...
%GIT_CMD% push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ======================================================================
    echo [SUCCESS] Code and dataset successfully uploaded to GitHub!
    echo Repository: https://github.com/jawakar01/kws-audio-data-engine
    echo ======================================================================
) else (
    echo.
    echo [NOTE] The push failed. If GitHub has commits that this folder does not:
    echo        1. Run: git pull --rebase origin main
    echo        2. Run: git push -u origin main
)

echo.
pause
