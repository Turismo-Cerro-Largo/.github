@echo off
setlocal
pushd "%~dp0.."
set "GIT_BASH=%ProgramFiles%\Git\bin\bash.exe"
if not exist "%GIT_BASH%" set "GIT_BASH=%LocalAppData%\Programs\Git\bin\bash.exe"
if not exist "%GIT_BASH%" set "GIT_BASH=bash.exe"
"%GIT_BASH%" scripts/iniciar-local.sh
set "RESULTADO=%ERRORLEVEL%"
popd
exit /b %RESULTADO%
