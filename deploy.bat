@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "HEXO=F:\soft\NVM\v26.15.0\hexo.cmd"
if not exist "%HEXO%" set "HEXO=hexo"
echo [1/5] hexo clean
call "%HEXO%" clean
echo [2/5] hexo generate
call "%HEXO%" generate
echo [3/5] hexo deploy
call "%HEXO%" deploy
echo [4/5] git commit ^& push source
git add -A
git commit -m "post: update blog"
git push origin source
echo.
echo Done: https://1314shanchui.github.io
pause
