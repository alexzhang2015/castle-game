#!/bin/bash

echo "🎮 启动游戏服务器..."

# 检查 Python 版本
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
elif command -v python &> /dev/null; then
    PYTHON_CMD="python"
else
    echo "❌ 未找到 Python，请安装 Python"
    exit 1
fi

# 启动 HTTP 服务器
cd "/Users/lauraluo/Documents/我的城堡"

echo "✅ 服务器启动在: http://localhost:8000"
echo "📱 请在浏览器访问: http://localhost:8000/my-castle-game.html"
echo ""
echo "按 Ctrl+C 停止服务器"
echo ""

$PYTHON_CMD -m http.server 8000
