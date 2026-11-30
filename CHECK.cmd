@echo off
setlocal
if not exist "%~dp0pnpm-lock.yaml" exit /b 1
node --version || exit /b 1
call pnpm.cmd --version
exit /b %errorlevel%
