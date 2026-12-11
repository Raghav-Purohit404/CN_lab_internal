@echo off
cd /d "%~dp0"
call mvn clean package
java -cp target\hello-1.0.jar com.dsce.App
pause
