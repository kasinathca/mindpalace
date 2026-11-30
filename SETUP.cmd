@echo off
setlocal
call "%~dp0CHECK.cmd" || exit /b 1
pushd "%~dp0" || exit /b 1
if exist "node_modules" (
  call pnpm.cmd --filter "@mindpalace/api" exec node -e "require('@prisma/client')"
  if errorlevel 1 (
    echo Review the existing pnpm installation before replacing it.
    popd
    exit /b 1
  )
  popd
  exit /b 0
)
call pnpm.cmd install --frozen-lockfile --ignore-scripts
if errorlevel 1 (
  popd
  exit /b 1
)
call pnpm.cmd --filter "@mindpalace/api" run db:generate
set "RC=%errorlevel%"
popd
exit /b %RC%
