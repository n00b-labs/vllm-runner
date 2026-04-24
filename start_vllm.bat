@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

if not exist ".env" (
    echo .env file not found
    pause
    exit /b 1
)

for /f "usebackq tokens=1,* delims==" %%A in (".env") do (
    set "_k=%%A"
    if not "!_k!"=="" if not "!_k:~0,1!"=="#" set "%%A=%%B"
)

if "%HF_TOKEN%"=="" (
    echo HF_TOKEN is missing in .env
    pause
    exit /b 1
)

if "%MODEL_ID%"=="" (
    echo MODEL_ID not set, using Qwen/Qwen3.6-27B
    set "MODEL_ID=Qwen/Qwen3.6-27B"
)

if "%MODELS_DIR%"=="" (
    set "MODELS_DIR=%USERPROFILE%\.cache\huggingface"
)

if "%MAX_MODEL_LEN%"=="" (
    set "MAX_MODEL_LEN=32768"
)

docker run --gpus all ^
  -v "%MODELS_DIR%:/root/.cache/huggingface" ^
  -e "HF_TOKEN=%HF_TOKEN%" ^
  -p 8000:8000 ^
  --ipc=host ^
  vllm/vllm-openai:latest ^
  %MODEL_ID% ^
  --max-model-len %MAX_MODEL_LEN% ^
  --dtype auto

pause