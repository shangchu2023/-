#!/usr/bin/env bash
# 安装 Ollama 并拉取 gemma4:e4b-cloud 模型

set -euo pipefail

# ── 1. 安装 Ollama ──────────────────────────────────────────────────────────
if ! command -v ollama &>/dev/null; then
  echo ">>> 安装 Ollama …"
  curl -fsSL https://ollama.com/install.sh | sh
else
  echo ">>> Ollama 已安装: $(ollama --version)"
fi

# ── 2. 启动 Ollama 服务（后台）──────────────────────────────────────────────
if ! pgrep -x ollama &>/dev/null; then
  echo ">>> 启动 Ollama 服务 …"
  ollama serve &>/tmp/ollama.log &
  sleep 3
else
  echo ">>> Ollama 服务已在运行"
fi

# ── 3. 拉取模型 ────────────────────────────────────────────────────────────
MODEL="${1:-gemma4:e4b-cloud}"
echo ">>> 拉取模型: $MODEL"
ollama pull "$MODEL"

echo ""
echo "✓ 完成！运行方式："
echo "  ./start.sh"
echo "  或者: ollama run $MODEL"
