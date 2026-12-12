@echo off
cd /d "%~dp0"
echo Compiling codesets... > compile_log.txt
for %%F in (RSBE01 BOOST NETPLAY NETBOOST) do (
  echo ===== %%F >> compile_log.txt
  echo.| GCTRealMate.exe -g -l "%~dp0%%F.txt" >> compile_log.txt 2>&1
)
echo DONE >> compile_log.txt
