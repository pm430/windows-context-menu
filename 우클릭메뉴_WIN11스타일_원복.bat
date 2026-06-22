@echo off
chcp 65001 > nul
echo Windows 11 기본 우클릭 메뉴로 원복 중...

reg delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f 2>nul
if %errorlevel% neq 0 (
    echo 이미 원복된 상태이거나 해당 레지스트리 키가 없습니다.
)

echo 탐색기 재시작 중...
taskkill /f /im explorer.exe > nul 2>&1
timeout /t 2 /nobreak > nul
start explorer.exe

echo.
echo 완료! Windows 11 기본 우클릭 메뉴로 원복되었습니다.
timeout /t 3 /nobreak > nul
