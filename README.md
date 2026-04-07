# Ollama + Gemma — Claude Code 本地后端

使用 [Ollama](https://ollama.com) 在本地运行 `gemma4:e4b-cloud`，并将其作为 Claude Code 的 API 后端。

## 快速开始

```bash
# 1. 安装 Ollama 并拉取模型
./setup.sh

# 2. 启动服务并进入 Claude / Ollama 会话
./start.sh
```

## 直接使用

```bash
# 仅使用 Ollama 运行模型
ollama run gemma4:e4b-cloud

# 指定 Claude Code 使用 Ollama 后端
ANTHROPIC_BASE_URL=http://127.0.0.1:11434/v1 \
ANTHROPIC_API_KEY=ollama \
claude --model gemma4:e4b-cloud
```

## 环境变量

| 变量 | 默认值 | 说明 |
|------|--------|------|
| `OLLAMA_HOST` | `127.0.0.1:11434` | Ollama 服务地址 |
| `OLLAMA_MODEL` | `gemma4:e4b-cloud` | 使用的模型 |
| `ANTHROPIC_BASE_URL` | `http://127.0.0.1:11434/v1` | Claude Code API 端点 |
| `ANTHROPIC_API_KEY` | `ollama` | 本地无需真实 key |

## 注意事项

- `gemma4:e4b-cloud` 为 Google Gemma 4 的云端优化版本，需要先通过 `ollama pull` 拉取。
- Claude Code 通过 `ANTHROPIC_BASE_URL` 连接 Ollama 的 OpenAI 兼容 API（`/v1`）。
- 若模型行为与 Claude 有差异，这是正常现象——Gemma 与 Claude 是不同的模型。
