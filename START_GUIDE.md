# 🎮 游戏启动指南（大模型AI版）

## ⚡ 快速启动（2步）

### Step 1: 启动 Ollama 服务

**打开终端1，运行：**
```bash
cd "/Users/lauraluo/Documents/我的城堡"
./start-ollama.sh
```

**或手动启动：**
```bash
export OLLAMA_ORIGINS="*"
ollama serve
```

**保持此终端运行！**

---

### Step 2: 启动游戏服务器

**打开新终端2，运行：**
```bash
cd "/Users/lauraluo/Documents/我的城堡"
./start-game-server.sh
```

**或手动启动：**
```bash
cd "/Users/lauraluo/Documents/我的城堡"
python3 -m http.server 8000
```

**浏览器会自动打开，如果没有，请访问：**
```
http://localhost:8000/my-castle-game.html
```

---

## 🎯 为什么需要 HTTP 服务器？

### 问题原因

直接双击打开 HTML 文件使用的是 `file://` 协议：
```
❌ file:///Users/lauraluo/Documents/我的城堡/my-castle-game.html
```

浏览器对 `file://` 协议有严格的 CORS 限制，无法访问 `http://127.0.0.1:11434`

### 解决方案

使用 HTTP 服务器，通过 `http://` 协议访问：
```
✅ http://localhost:8000/my-castle-game.html
```

这样就可以正常访问 Ollama API 了！

---

## 📋 完整启动流程

### 终端1 (Ollama)
```bash
cd "/Users/lauraluo/Documents/我的城堡"

# 方式1: 使用启动脚本
./start-ollama.sh

# 方式2: 手动启动
export OLLAMA_ORIGINS="*"
ollama serve
```

**应该看到：**
```
✅ Ollama 服务启动成功！
📡 API 地址: http://127.0.0.1:11434

可用模型:
NAME              ID              SIZE      MODIFIED
deepseek-r1:8b    6995872bfe4c    5.2 GB    22 hours ago
```

**保持此终端运行！**

---

### 终端2 (游戏服务器)
```bash
cd "/Users/lauraluo/Documents/我的城堡"

# 方式1: 使用启动脚本
./start-game-server.sh

# 方式2: 手动启动
python3 -m http.server 8000
```

**应该看到：**
```
🎮 启动游戏服务器...
✅ 服务器启动在: http://localhost:8000
📱 请在浏览器访问: http://localhost:8000/my-castle-game.html
```

**保持此终端运行！**

---

### 浏览器

**访问：**
```
http://localhost:8000/my-castle-game.html
```

**配置 AI：**
1. AI 设置 (玩家2)
   - 对战模式：**AI 玩家** ✓
   - AI 引擎：**🚀 大模型AI - DeepSeek R1** ✓

2. 点击 **"测试连接"**
   - 应该显示：✅ **已连接**

3. 点击 **"开始游戏"**

---

## 🔍 验证连接成功

### 游戏日志应显示：
```
🧠 AI引擎设置为: 大模型AI (DeepSeek R1)
✅ Ollama 连接成功！模型: deepseek-r1:8b
```

### 浏览器控制台（F12）应显示：
```
✅ Ollama 连接成功，可用模型: deepseek-r1:8b
```

### AI 回合日志：
```
🚀 [大模型AI] 启动中...
🧠 [DeepSeek AI] 正在分析局势...

📊 局势: 早期阶段，经济发展优先
🎯 策略: boom - 建立经济基础
💭 原因: 稳定发展，积累优势

📋 操作计划:
  🔥 1. 建造麦田
  ⭐ 2. 建造伐木场
```

---

## 🛑 停止服务

### 游戏结束后：

**终端1 (Ollama):**
```bash
按 Ctrl+C 停止
```

**终端2 (游戏服务器):**
```bash
按 Ctrl+C 停止
```

**或者：**
```bash
# 查找并停止所有相关进程
pkill -f "ollama serve"
pkill -f "http.server 8000"
```

---

## 🚨 常见问题

### Q1: 端口 8000 被占用

**错误：**
```
OSError: [Errno 48] Address already in use
```

**解决：**
```bash
# 找到占用进程
lsof -i :8000

# 杀掉进程
kill -9 <PID>

# 或使用其他端口
python3 -m http.server 8001
# 访问 http://localhost:8001/my-castle-game.html
```

### Q2: 仍然无法连接 Ollama

**在浏览器控制台运行：**
```javascript
// 测试 Ollama API
fetch('http://127.0.0.1:11434/api/tags')
  .then(r => r.json())
  .then(d => console.log('✅ API 正常:', d))
  .catch(e => console.error('❌ API 错误:', e))
```

**如果显示 CORS 错误：**
```bash
# 确保 Ollama 启动时配置了 ORIGINS
pkill -f ollama
export OLLAMA_ORIGINS="*"
ollama serve
```

### Q3: Python 未安装

```bash
# 安装 Python 3
brew install python3

# 或使用 Node.js
npx http-server -p 8000
```

---

## 🎬 一键启动脚本（高级）

创建 `start-all.sh`：

```bash
#!/bin/bash

echo "🚀 启动所有服务..."

# 启动 Ollama
echo "1️⃣ 启动 Ollama..."
pkill -f "ollama serve" 2>/dev/null
export OLLAMA_ORIGINS="*"
ollama serve > /tmp/ollama.log 2>&1 &
sleep 3

# 启动游戏服务器
echo "2️⃣ 启动游戏服务器..."
pkill -f "http.server 8000" 2>/dev/null
cd "/Users/lauraluo/Documents/我的城堡"
python3 -m http.server 8000 > /tmp/game-server.log 2>&1 &
sleep 2

# 打开浏览器
echo "3️⃣ 打开浏览器..."
open "http://localhost:8000/my-castle-game.html"

echo ""
echo "✅ 所有服务已启动！"
echo "📱 游戏地址: http://localhost:8000/my-castle-game.html"
echo ""
echo "停止服务:"
echo "  pkill -f 'ollama serve'"
echo "  pkill -f 'http.server 8000'"
```

**使用：**
```bash
chmod +x start-all.sh
./start-all.sh
```

---

## 📊 服务状态检查

```bash
# 检查 Ollama
ps aux | grep "ollama serve" | grep -v grep

# 检查游戏服务器
ps aux | grep "http.server" | grep -v grep

# 检查端口
lsof -i :11434  # Ollama
lsof -i :8000   # 游戏服务器
```

---

## 🌐 其他启动方式

### 方式1: 使用 Node.js

```bash
# 安装 http-server
npm install -g http-server

# 启动
cd "/Users/lauraluo/Documents/我的城堡"
http-server -p 8000 -c-1
```

### 方式2: 使用 PHP

```bash
cd "/Users/lauraluo/Documents/我的城堡"
php -S localhost:8000
```

### 方式3: 使用 Ruby

```bash
cd "/Users/lauraluo/Documents/我的城堡"
ruby -run -e httpd . -p 8000
```

---

## 🎯 推荐工作流

### 日常使用

1. **打开终端**
2. **运行启动脚本**
   ```bash
   cd "/Users/lauraluo/Documents/我的城堡"
   ./start-all.sh
   ```
3. **在浏览器中游戏**
4. **结束时关闭终端或按 Ctrl+C**

### 调试模式

保持两个终端可见，实时查看日志：

**终端布局：**
```
┌────────────────────┬────────────────────┐
│   Ollama 服务      │   游戏服务器       │
│   ollama serve     │   python3 -m ...   │
│                    │                    │
│   [实时日志]       │   [HTTP 请求]      │
└────────────────────┴────────────────────┘
```

---

## ✅ 成功标志

### 终端1 (Ollama)
```
✅ Ollama 服务启动成功！
📡 API 地址: http://127.0.0.1:11434
```

### 终端2 (游戏服务器)
```
Serving HTTP on :: port 8000 (http://[::]:8000/) ...
```

### 浏览器
```
✅ Ollama 连接成功！模型: deepseek-r1:8b
```

### 游戏运行
```
🧠 [DeepSeek AI] 深度分析...
📊 局势: ...
🎯 策略: ...
```

---

**现在按照上述步骤，应该可以成功连接了！** 🎉

**关键点：使用 http://localhost:8000 访问，不要直接打开文件！** 🔑
