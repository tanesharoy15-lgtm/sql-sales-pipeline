@echo off
sqlcmd -S LAPTOP-1URUG60P\SQLEXPRESS -d sales_project -i C:\Scripts\daily_report.sql -o C:\Scripts\output_log.txt -C

findstr /I "Error" C:\Scripts\output_log.txt > nul

if %errorlevel%==0 (
    echo Error found in output - sending alert email...
    powershell -ExecutionPolicy Bypass -File "C:\Scripts\send_alert.ps1"
) else (
    echo No errors found. All queries ran successfully.
)
