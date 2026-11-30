@echo off
setlocal
call "%~dp0SETUP.cmd" || exit /b 1
pushd "%~dp0" || exit /b 1
call pnpm.cmd run dev
set "RC=%errorlevel%"
popd
exit /b %RC%
