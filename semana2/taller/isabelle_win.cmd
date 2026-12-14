@echo off
if /I "%~1"=="getenv" if /I "%~2"=="-b" if /I "%~3"=="ISABELLE_HOME" (
    echo C:\Users\IVAN\Documents\Isabelle2025-2
    exit /b 0
)
"C:\Users\IVAN\Documents\Isabelle2025-2\bin\isabelle.cmd" %*
