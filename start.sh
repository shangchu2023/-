#!/usr/bin/env bash
# 启动 Ollama 服务，并将 Claude Code 指向 Ollama 后端运行 gemma4:e4b-cloud

set -euo pipefail

MODEL="${OLLAMA_MODEL:-gemma4:e4b-cloud}"
OLLAMA_HOST="${OLLAMA_HOST:-127.0.0.1:11434}"

# ── 启动 Ollama 服务 ────────────────────────────────────────────────────────
if ! pgrep -x ollama &>/dev/null; then
  echo ">>> 启动 Ollama 服务 …"
  OLLAMA_HOST="$OLLAMA_HOST" ollama serve &>/tmp/ollama.log &
  OLLAMA_PID=$!
  echo "    PID: $OLLAMA_PID  日志: /tmp/ollama.log"

  # 等待服务就绪
  for i in {1..15}; do
    if curl -sf "http://$OLLAMA_HOST/api/tags" &>/dev/null; then
      echo "    Ollama 就绪"
      break
    fi
    sleep 1
  done
else
  echo ">>> Ollama 服务已在运行"
fi

# ── 检查模型是否已拉取 ──────────────────────────────────────────────────────
if ! ollama list 2>/dev/null | grep -q "$MODEL"; then
  echo ">>> 模型 $MODEL 不存在，正在拉取 …"
  ollama pull "$MODEL"
fi

# ── 启动 Claude Code（Ollama 后端）────────────────────────────────────────
# Claude Code 通过 ANTHROPIC_BASE_URL 和 ANTHROPIC_API_KEY 连接兼容接口
# 使用 ollama-anthropic 兼容层或直接使用 OpenAI 兼容接口
export ANTHROPIC_BASE_URL="http://$OLLAMA_HOST/v1"
export ANTHROPIC_API_KEY="ollama"           # Ollama 本地不需要真实 key
export CLAUDE_MODEL="$MODEL"

echo ""
echo ">>> 连接配置:"
echo "    ANTHROPIC_BASE_URL = $ANTHROPIC_BASE_URL"
echo "    MODEL              = $MODEL"
echo ""

# 如果有 claude CLI 则直接启动，否则进入交互式 ollama
if command -v claude &>/dev/null; then
  exec claude --model "$MODEL" "$@"
else
  echo ">>> claude CLI 未找到，使用 ollama run 代替"
  exec ollama run "$MODEL"
fi
