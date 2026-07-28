@echo off
chcp 65001 >nul
title 2진수와 부울 대수 학습실 - 로컬 서버
cd /d "%~dp0"

rem ── 파이썬 명령을 찾는다 (python 또는 py) ──────────────────────
set "PYCMD="
where python >nul 2>nul
if %errorlevel%==0 set "PYCMD=python"
if defined PYCMD goto RUN
where py >nul 2>nul
if %errorlevel%==0 set "PYCMD=py"
if defined PYCMD goto RUN
goto NOPY

:RUN
echo.
echo  ================================================
echo    2진수와 부울 대수 학습실 - 로컬 서버
echo  ================================================
echo    주소 : http://localhost:8000
echo    종료 : 이 창에서 Ctrl + C  또는 창 닫기
echo  ================================================
echo.
start "" http://localhost:8000
%PYCMD% -m http.server 8000
goto END

:NOPY
echo.
echo  [알림] 이 컴퓨터에서 Python을 찾지 못했습니다.
echo.
echo  로컬 서버 없이도 수업할 수 있습니다.
echo  같은 폴더의 index.html 을 그냥 더블클릭하세요.
echo.

:END
pause
