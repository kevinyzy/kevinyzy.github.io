@echo off
title Resume - HTML to PDF
setlocal

rem ===== paths - edit here if files move =====
set "EDGE=C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
set "SRC=D:\yang\code\kevinyzy.github.io\resume.html"
set "OUT=D:\yang\code\kevinyzy.github.io\resume.pdf"

echo.
echo  Converting resume.html to resume.pdf ...
echo.

if not exist "%EDGE%" (
  echo  [ERROR] Microsoft Edge not found at:
  echo  %EDGE%
  echo  Edit the EDGE variable inside this bat file.
  pause
  exit /b 1
)

if not exist "%SRC%" (
  echo  [ERROR] resume.html not found at:
  echo  %SRC%
  pause
  exit /b 1
)

rem remove old pdf so the success check is reliable
if exist "%OUT%" del "%OUT%"

rem convert backslashes to forward slashes for the file:// URL
set "SRCURL=%SRC:\=/%"

"%EDGE%" --headless --disable-gpu --no-first-run --no-pdf-header-footer --print-to-pdf="%OUT%" "file:///%SRCURL%"

if exist "%OUT%" (
  echo.
  echo  [OK] PDF created:
  echo  %OUT%
  timeout /t 2 /nobreak >nul
  start "" "%OUT%"
) else (
  echo.
  echo  [ERROR] PDF was not created.
  echo  Fallback: open resume.html in Edge, press Ctrl+P, choose Save as PDF.
  pause
)

endlocal
exit
