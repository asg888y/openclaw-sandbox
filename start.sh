#!/bin/bash
# OpenClaw Sandbox 启动脚本（沙箱模式）

set -e

SANDBOX_DIR="$HOME/openclaw-sandbox"
CONFIG_DIR="$SANDBOX_DIR/config"
LOG_DIR="$SANDBOX_DIR/logs"
WORKSPACE="$SANDBOX_DIR/workspace"

# 创建必要目录
mkdir -p "$LOG_DIR" "$WORKSPACE"

echo "=========================================="
echo "OpenClaw Sandbox 启动"
echo "=========================================="
echo "配置目录: $CONFIG_DIR"
echo "工作空间: $WORKSPACE"
echo "日志目录: $LOG_DIR"
echo "模型: xunfei/astron-code-latest"
echo "飞书App ID: cli_a97762487cb81bc1"
echo "Gateway端口: 18790"
echo "=========================================="
echo ""

# 切换到沙箱目录
cd "$SANDBOX_DIR"

# 使用 sandbox-exec 启动
sandbox-exec -f "$SANDBOX_DIR/sandbox-profile.sb" \
  env OPENCLAW_CONFIG_DIR="$CONFIG_DIR" \
      OPENCLAW_DATA_DIR="$SANDBOX_DIR" \
      OPENCLAW_LOG_DIR="$LOG_DIR" \
      NODE_OPTIONS="--max-old-space-size=1024" \
      openclaw gateway --port 18790
