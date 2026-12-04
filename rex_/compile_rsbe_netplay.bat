@echo off
cd /d "%~dp0"
echo Compiling RSBE01 + NETPLAY... > compile_zero_log.txt
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0apply_tag_costume_fix.ps1" >> compile_zero_log.txt 2>&1
for %%F in (RSBE01 NETPLAY) do (
  echo ===== %%F >> compile_zero_log.txt
  echo.| GCTRealMate.exe -g -l "%~dp0%%F.txt" >> compile_zero_log.txt 2>&1
)
echo DONE >> compile_zero_log.txt
