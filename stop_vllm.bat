@echo off
setlocal
cd /d "%~dp0"

for /f "tokens=*" %%i in ('docker ps -q --filter "ancestor=vllm/vllm-openai:latest"') do (
    echo Killing vLLM container %%i...
    docker kill %%i
    docker rm %%i
)

if errorlevel 1 (
    echo No running vLLM container found.
)

pause
