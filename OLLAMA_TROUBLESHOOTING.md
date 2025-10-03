# 🔧 Ollama 连接故障排查指南

## ✅ 已解决：CORS 跨域问题

你遇到的问题是浏览器的 **CORS（跨域资源共享）** 安全限制。

### 问题原因
- Ollama 默认不允许网页跨域访问
- 浏览器阻止了游戏访问本地 API

### 解决方案
已配置 Ollama 允许跨域访问：
```bash
OLLAMA_ORIGINS="*" ollama serve
```

---

## 🧪 验证连接

### 在游戏中测试

1. **刷新游戏页面** (Cmd+R 或 F5)
2. **AI 设置区域**
   - 选择 "🚀 大模型AI - DeepSeek R1"
   - 点击 **"测试连接"** 按钮
3. **查看状态**
   - ✅ 已连接 → 成功！
   - ❌ 连接失败 → 继续下面的步骤

### 浏览器控制台检查

1. **打开开发者工具**
   - Mac: `Cmd + Option + I`
   - Windows: `F12`

2. **切换到 Console 标签**

3. **运行测试命令**
```javascript
// 测试 Ollama 连接
await game.testOllama()

// 查看客户端配置
game.ollamaClient
```

---

## 🔍 详细排查步骤

### Step 1: 确认服务运行

```bash
# 检查进程
ps aux | grep ollama

# 应该看到类似输出：
# lauraluo  74851  ... ollama serve
```

### Step 2: 检查端口

```bash
# 检查端口监听
lsof -i :11434

# 应该看到 ollama 进程
```

### Step 3: 测试 API（终端）

```bash
# 获取模型列表
curl http://127.0.0.1:11434/api/tags

# 应该返回 JSON 数据
```

### Step 4: 浏览器网络检查

1. 打开开发者工具 → **Network** 标签
2. 点击游戏中的 "测试连接"
3. 查看请求：
   - ✅ **Status 200** → API 正常
   - ❌ **CORS error** → 需要重启 Ollama（见下方）
   - ❌ **Failed to fetch** → 检查服务是否运行

---

## 🛠️ 常见错误解决

### 错误1: CORS Policy 错误

**控制台显示：**
```
Access to fetch at 'http://127.0.0.1:11434/...' from origin 'file://'
has been blocked by CORS policy
```

**解决：**
```bash
# 1. 停止服务
pkill -f "ollama serve"

# 2. 重启并允许跨域
export OLLAMA_ORIGINS="*"
ollama serve

# 或使用启动脚本
cd "/Users/lauraluo/Documents/我的城堡"
./start-ollama.sh
```

### 错误2: Connection Refused

**控制台显示：**
```
Failed to fetch
net::ERR_CONNECTION_REFUSED
```

**解决：**
```bash
# 启动服务
ollama serve

# 或后台启动
ollama serve &
```

### 错误3: Model Not Found

**控制台显示：**
```
model 'deepseek-r1:8b' not found
```

**解决：**
```bash
# 下载模型
ollama pull deepseek-r1:8b

# 验证
ollama list
```

---

## 🚀 永久解决方案

### 方案1: 配置环境变量

**macOS/Linux (添加到 ~/.zshrc 或 ~/.bashrc):**
```bash
export OLLAMA_ORIGINS="*"
export OLLAMA_HOST="0.0.0.0:11434"
```

**重新加载配置:**
```bash
source ~/.zshrc
```

### 方案2: 创建启动别名

**添加到 ~/.zshrc:**
```bash
alias ollama-game='OLLAMA_ORIGINS="*" ollama serve'
```

**使用:**
```bash
ollama-game
```

### 方案3: 使用启动脚本

```bash
# 每次游戏前运行
cd "/Users/lauraluo/Documents/我的城堡"
./start-ollama.sh
```

---

## 📱 快速检查清单

开始游戏前，确认以下项目：

- [ ] Ollama 已安装 (`ollama --version`)
- [ ] 模型已下载 (`ollama list` 看到 `deepseek-r1:8b`)
- [ ] 服务在运行 (`ps aux | grep ollama`)
- [ ] 端口正常 (`lsof -i :11434`)
- [ ] 跨域已配置 (`OLLAMA_ORIGINS="*"`)

---

## 🔄 重启服务完整流程

```bash
# 1. 停止所有 ollama 进程
pkill -f ollama

# 2. 配置跨域并启动
export OLLAMA_ORIGINS="*"
ollama serve &

# 3. 等待启动
sleep 3

# 4. 验证
ps aux | grep ollama
ollama list

# 5. 刷新游戏页面并测试连接
```

---

## 💡 最佳实践

### 游戏启动流程

1. **打开终端**
2. **启动 Ollama**
   ```bash
   OLLAMA_ORIGINS="*" ollama serve
   ```
3. **保持终端运行**（不要关闭）
4. **打开游戏**
5. **测试连接**
6. **开始游戏**

### 关闭流程

1. **退出游戏**
2. **终端按 Ctrl+C 停止 Ollama**
3. **或保持 Ollama 运行供后续使用**

---

## 🆘 仍然无法连接？

### 终极调试方法

**在浏览器控制台运行：**
```javascript
// 1. 查看错误详情
game.ollamaClient.testConnection()
  .then(result => console.log('连接结果:', result))
  .catch(err => console.error('连接错误:', err))

// 2. 手动测试 API
fetch('http://127.0.0.1:11434/api/tags')
  .then(r => r.json())
  .then(d => console.log('API 响应:', d))
  .catch(err => console.error('Fetch 错误:', err))

// 3. 查看配置
console.log('Ollama URL:', game.ollamaClient.baseURL)
console.log('模型名称:', game.ollamaClient.model)
```

### 日志查看

```bash
# 查看 Ollama 日志
cat "/Users/lauraluo/Documents/我的城堡/ollama.log"

# 实时查看
tail -f "/Users/lauraluo/Documents/我的城堡/ollama.log"
```

---

## 📞 获取帮助

如果以上方法都无法解决，请提供以下信息：

1. **系统信息**
   ```bash
   uname -a
   ollama --version
   ```

2. **服务状态**
   ```bash
   ps aux | grep ollama
   lsof -i :11434
   ```

3. **浏览器控制台截图**
   - Console 标签的错误信息
   - Network 标签的请求详情

4. **Ollama 日志**
   ```bash
   cat ollama.log
   ```

---

**当前状态：**
- ✅ Ollama 已安装
- ✅ 模型已下载 (deepseek-r1:8b)
- ✅ 服务已启动 (进程 74851)
- ✅ 跨域已配置

**下一步：刷新游戏页面，点击"测试连接"！** 🎮
