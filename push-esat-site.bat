@echo off
cd /d "%~dp0"
echo.
echo STEP 1: On github.com click New repository, name it   esat-site   (leave it EMPTY, no README), then Create.
echo.
echo Press any key ONLY after you created the empty repository.
pause >nul
if not exist .git git init -b main
git config user.name "Esat Ali Ekinci"
git config user.email "esadaliekinci-source@users.noreply.github.com"
git add -A
git commit -m "Esat Ali Ekinci website"
git remote remove origin >nul 2>&1
git remote add origin https://github.com/esadaliekinci-source/esat-site.git
git push -u origin main
if errorlevel 1 goto fail
echo.
echo DONE. The files are on GitHub. Now import the repo "esat-site" in Vercel (or Cloudflare Pages).
pause
exit /b 0
:fail
echo.
echo Something went wrong. Send me the message above.
pause
