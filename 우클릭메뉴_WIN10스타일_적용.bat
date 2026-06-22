@echo off
chcp 65001 > nul
echo Windows 10 스타일 우클릭 메뉴 적용 중...

reg add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /ve /t REG_SZ /d "" /f

echo 탐색기 재시작 중...
taskkill /f /im explorer.exe > nul 2>&1
timeout /t 2 /nobreak > nul
start explorer.exe

echo.
echo 완료! Windows 10 스타일 우클릭 메뉴가 적용되었습니다.
timeout /t 3 /nobreak > nul
