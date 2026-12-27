@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo [1/5] hexo clean
call hexo clean
echo [2/5] hexo generate
call hexo generate
echo [3/5] hexo deploy
call hexo deploy
echo [4/5] git commit ^& push source
git add -A
git commit -m "post: update blog"
git push origin source
echo.
echo Done: https://1314shanchui.github.io
pause
