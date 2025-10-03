# 🚀 Ollama AI 快速启动指南

5分钟开始与本地大模型 AI 对战！

---

## ⚡ 3步启动

### Step 1: 安装 Ollama (2分钟)

```bash
# macOS/Linux
curl -fsSL https://ollama.ai/install.sh | sh

# 或访问 https://ollama.ai/download 下载
```

### Step 2: 下载模型 (3分钟)

```bash
ollama pull deepseek-r1:8b
```

**等待下载** (~4.7GB，视网速而定)

### Step 3: 启动并游戏 (1分钟)

```bash
# 启动 Ollama
ollama serve

# 打开游戏 (保持 Ollama 运行)
# 打开 my-castle-game.html
```

---

## 🎮 游戏中配置

### 1. 选择 AI 引擎

```
AI 设置 (玩家2)
  ├─ 对战模式: [◉ AI 玩家]
  ├─ AI 难度: [中等]
  └─ AI 引擎: [🚀 大模型AI - DeepSeek R1]
```

### 2. 测试连接

点击 **"测试连接"** 按钮

✅ **已连接** → 开始游戏
❌ **连接失败** → 检查 Ollama 是否运行

### 3. 开始对战

点击 **"开始游戏"**，享受与超级 AI 的对决！

---

## 🧠 AI 能力展示

### 智能分析
```
🧠 [DeepSeek AI] 深度分析:
📊 局势: 敌方经济领先，我方军事优势
🎯 策略: attack - 趁敌弱点快速进攻
💭 原因: 抓住时机窗口，一波定胜负
```

### 多策略切换
- **Rush** - 早期快攻
- **Boom** - 爆经济发展
- **Defend** - 防守反击
- **Attack** - 全力进攻

### 思考可视化
```
📋 操作计划:
  🔥 1. 建造兵营 (优先级: 9)
  ⭐ 2. 训练5个士兵 (优先级: 8)
  📌 3. 建造加农炮 (优先级: 7)
```

---

## ❓ 常见问题

### Q: Ollama 启动失败？
```bash
# 检查端口是否被占用
lsof -i :11434

# 杀掉占用进程
kill -9 <PID>

# 重启 Ollama
ollama serve
```

### Q: 连接显示失败？
1. 确认 Ollama 在运行: `ps aux | grep ollama`
2. 测试 API: `curl http://127.0.0.1:11434/api/tags`
3. 检查防火墙设置

### Q: AI 响应很慢？
- **正常响应时间**: 5-15秒
- **优化方法**:
  - 使用量化模型: `ollama pull deepseek-r1:8b-q4`
  - 关闭其他程序释放内存
  - 考虑使用 GPU 版本

### Q: 模型下载失败？
```bash
# 使用镜像源
export OLLAMA_HOST=https://mirror.ollama.ai

# 重新下载
ollama pull deepseek-r1:8b
```

---

## 🎯 游戏技巧

### 对抗大模型 AI

1. **早期速攻**
   - AI 需要时间分析，早期快攻打乱节奏
   - 2个兵营 + 快速爆兵

2. **经济压制**
   - 大量金矿 + 资源优势
   - 拖到后期靠建筑数量获胜

3. **防守反击**
   - 城墙 + 回血核心固守
   - 等待 AI 失误

4. **加农炮流**
   - 多个加农炮远程轰炸
   - AI 难以应对范围攻击

---

## 📊 性能要求

### 最低配置
- CPU: 4核心
- 内存: 8GB
- 硬盘: 10GB 可用空间

### 推荐配置
- CPU: 8核心+
- 内存: 16GB+
- GPU: NVIDIA (可选，大幅提速)

---

## 🔄 卸载

```bash
# 删除模型
ollama rm deepseek-r1:8b

# 卸载 Ollama (macOS)
/usr/local/bin/ollama-uninstall

# 清理缓存
rm -rf ~/.ollama
```

---

## 🆘 获取帮助

- **查看日志**: 浏览器 Console (F12)
- **Ollama 日志**: `ollama logs`
- **问题反馈**: GitHub Issues

---

## 🎉 立即开始！

```bash
# 一键启动
ollama serve &
open my-castle-game.html
```

**祝你战胜 AI！** 🏆
