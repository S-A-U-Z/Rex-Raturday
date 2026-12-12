@echo off
cd /d "%~dp0"
echo Compiling codesets... > compile_log.txt
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0apply_tag_costume_fix.ps1" >> compile_log.txt 2>&1
for %%F in (RSBE01 BOOST NETPLAY NETBOOST) do (
  echo ===== %%F >> compile_log.txt
  echo.| GCTRealMate.exe -g -l "%~dp0%%F.txt" >> compile_log.txt 2>&1
)
echo DONE >> compile_log.txt
