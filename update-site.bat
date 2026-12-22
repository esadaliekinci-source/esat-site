@echo off
cd /d "%~dp0"
git add -A
git commit -m "Update site"
git push origin main
if errorlevel 1 goto fail
echo.
echo DONE. Vercel will update the site in about 30 seconds.
pause
exit /b 0
:fail
echo.
echo Something went wrong. Send a screenshot of this window.
pause
