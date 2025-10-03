#!/bin/bash

echo "🚀 启动 Ollama 服务..."

# 检查 Ollama 是否安装
if ! command -v ollama &> /dev/null; then
    echo "❌ Ollama 未安装"
    echo "请运行: curl -fsSL https://ollama.ai/install.sh | sh"
    exit 1
fi

# 检查模型是否存在
if ! ollama list | grep -q "deepseek-r1:8b"; then
    echo "📦 下载 DeepSeek R1 模型..."
    ollama pull deepseek-r1:8b
fi

# 杀掉已存在的 Ollama 进程
pkill -f "ollama serve" 2>/dev/null

# 启动 Ollama（允许跨域）
echo "🔧 配置跨域访问..."
export OLLAMA_ORIGINS="*"
export OLLAMA_HOST="0.0.0.0:11434"

echo "✅ 启动服务..."
ollama serve &

# 等待服务启动
sleep 3

# 测试连接
echo "🧪 测试连接..."
if curl -s http://127.0.0.1:11434/api/tags > /dev/null; then
    echo "✅ Ollama 服务启动成功！"
    echo "📡 API 地址: http://127.0.0.1:11434"
    echo ""
    echo "可用模型:"
    ollama list
    echo ""
    echo "现在可以打开游戏了！"
else
    echo "❌ 服务启动失败，请检查日志"
fi
