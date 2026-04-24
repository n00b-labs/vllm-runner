# vLLM Local Runner

Run LLM models locally via [vLLM](https://github.com/vllm-project/vllm) in Docker with an OpenAI-compatible API.

## Requirements

- Docker with GPU support (nvidia-container-toolkit)
- NVIDIA GPU with sufficient VRAM
- [Hugging Face](https://huggingface.co) account with an access token

## Setup

Copy `.env.example` to `.env` and fill in your values:

```bash
cp .env.example .env
```

```env
HF_TOKEN=hf_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
MODEL_ID=Qwen/Qwen3.6-27B
MODELS_DIR=C:\Users\<username>\.cache\huggingface
```

- `HF_TOKEN` — required, your Hugging Face access token
- `MODEL_ID` — optional, defaults to `Qwen/Qwen3.6-27B`
- `MODELS_DIR` — optional, defaults to the standard HF cache (`%USERPROFILE%\.cache\huggingface`)

## Run

```bat
start_vllm.bat
```

The server starts at `http://localhost:8000` with an OpenAI-compatible API.

## Launch parameters

| Parameter | Value | Description |
|---|---|---|
| `--max-model-len` | 65536 | Maximum context length (64k tokens) |
| `--dtype` | auto | Auto-select data type (fp16/bf16) |
| `--ipc` | host | Shared memory for fast inter-process communication |

Models are cached in `MODELS_DIR` and won't be re-downloaded on subsequent runs.

## VRAM monitoring

Check GPU memory usage (run on the host, not inside the container):

```bash
nvidia-smi --query-gpu=name,memory.used,memory.free,memory.total --format=csv
```

Live monitoring:

```bash
nvidia-smi dmon -s m
```

## API usage

```bash
curl http://localhost:8000/v1/models
```

```bash
curl http://localhost:8000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "Qwen/Qwen3.6-27B",
    "messages": [{"role": "user", "content": "Hello!"}]
  }'
```
