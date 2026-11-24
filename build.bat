@echo off
chcp 65001 > nul
REM ===== 효성전기 챔버 제어 시스템 실행 파일 빌드 (Windows) =====
REM 이 파일이 있는 폴더에서 더블클릭 또는 명령 프롬프트에서 build.bat 실행
cd /d "%~dp0"

where uv > nul 2>&1
if errorlevel 1 goto :no_uv

echo [1/2] uv 가상환경과 빌드 패키지 확인 중...
uv sync --frozen --group build || goto :err

echo [2/2] 실행 파일 만드는 중...
uv run --frozen --group build pyinstaller --noconfirm --clean hyosung.spec || goto :err

echo.
echo 완료: dist\HyosungChamber\HyosungLauncher.exe
explorer dist\HyosungChamber
goto :eof

:no_uv
echo.
echo uv가 설치되어 있지 않습니다.
echo 설치 후 다시 실행하세요: winget install --id astral-sh.uv -e
pause
goto :eof

:err
echo.
echo 빌드 실패 - 위 메시지를 확인하세요.
pause
