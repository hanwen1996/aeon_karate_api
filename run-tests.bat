@echo off
setlocal
if "%GOREST_TOKEN%"=="" (
  echo GOREST_TOKEN is not set.
  echo Run: set GOREST_TOKEN=YOUR_TOKEN
  exit /b 1
)
call "%~dp0mvnw.cmd" clean test
exit /b %ERRORLEVEL%
