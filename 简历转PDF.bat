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

rem goto style - no parenthesized blocks, safe with (x86) in paths
if not exist "%EDGE%" goto :no_edge
if not exist "%SRC%" goto :no_src

rem remove old pdf so the success check is reliable
if exist "%OUT%" del "%OUT%"

rem convert backslashes to forward slashes for the file:// URL
set "SRCURL=%SRC:\=/%"

"%EDGE%" --headless --disable-gpu --no-first-run --no-pdf-header-footer --print-to-pdf="%OUT%" "file:///%SRCURL%"

if not exist "%OUT%" goto :failed

echo.
echo  [OK] PDF created:
echo  %OUT%
%SystemRoot%\System32\ping.exe -n 3 127.0.0.1 >nul
start "" "%OUT%"
goto :done

:no_edge
echo.
echo  [ERROR] Microsoft Edge not found at:
echo  %EDGE%
echo  Edit the EDGE variable inside this bat file.
pause
exit /b 1

:no_src
echo.
echo  [ERROR] resume.html not found at:
echo  %SRC%
pause
exit /b 1

:failed
echo.
echo  [ERROR] PDF was not created.
echo  Fallback: open resume.html in Edge, press Ctrl+P, choose Save as PDF.
pause
exit /b 1

:done
endlocal
exit /b 0
