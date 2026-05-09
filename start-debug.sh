#!/bin/bash
# OpenClaw Sandbox 直接启动脚本（调试模式）
# 使用 --profile sandbox 隔离配置

set -e

SANDBOX_DIR="$HOME/openclaw-sandbox"
LOG_DIR="$SANDBOX_DIR/logs"
WORKSPACE="$SANDBOX_DIR/workspace"

# 创建必要目录
mkdir -p "$LOG_DIR" "$WORKSPACE"

echo "=========================================="
echo "OpenClaw Sandbox 启动 (调试模式)"
echo "=========================================="
echo "Profile: sandbox"
echo "配置目录: ~/.openclaw-sandbox/"
echo "工作空间: $WORKSPACE"
echo "模型: xunfei/astron-code-latest"
echo "飞书App ID: cli_a97762487cb81bc1"
echo "Gateway端口: 18790"
echo "=========================================="
echo ""

# 使用 --profile sandbox 隔离配置
# 这会使用 ~/.openclaw-sandbox/ 作为配置目录
openclaw --profile sandbox gateway --port 18790
