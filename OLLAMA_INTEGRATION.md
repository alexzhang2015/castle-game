# 🤖 Ollama 本地大模型 AI 集成指南

## 概述

"我的城堡"游戏现已集成本地 Ollama 大模型 AI（DeepSeek R1），提供超越传统规则 AI 的智能对战体验。

---

## 🚀 快速开始

### 1. 安装 Ollama

#### macOS/Linux:
```bash
curl -fsSL https://ollama.ai/install.sh | sh
```

#### Windows:
访问 [https://ollama.ai/download](https://ollama.ai/download) 下载安装程序

### 2. 下载 DeepSeek R1 模型

```bash
ollama pull deepseek-r1:8b
```

**模型信息:**
- 名称: `deepseek-r1:8b`
- 大小: ~4.7GB
- 推理能力: 强推理、策略分析
- 参数量: 8B

### 3. 启动 Ollama 服务

```bash
ollama serve
```

**默认端口:** `http://127.0.0.1:11434`

### 4. 验证安装

```bash
# 测试模型
ollama run deepseek-r1:8b "你好"

# 查看已安装模型
ollama list
```

---

## 🎮 游戏中使用

### 启用大模型 AI

1. **打开游戏**
2. **AI 设置区域** 找到"AI 引擎"选项
3. **选择** "🚀 大模型AI - DeepSeek R1 (本地Ollama)"
4. **测试连接** 点击"测试连接"按钮
5. **开始游戏** 选择"AI 玩家"并开始对战

### UI 界面说明

```
┌─────────────────────────────────────────┐
│  🤖 AI 设置 (玩家2)                       │
├─────────────────────────────────────────┤
│                                          │
│  对战模式: ○ 人类玩家  ◉ AI 玩家         │
│                                          │
│  AI 难度: [中等 - 启发式决策 ▼]          │
│                                          │
│  🧠 AI 引擎:                              │
│  [🚀 大模型AI - DeepSeek R1 ▼]           │
│                                          │
│  ✅ 已连接  [测试连接]                    │
└─────────────────────────────────────────┘
```

---

## 🧠 大模型 AI 特性

### 1. 深度局势分析
```
🧠 [DeepSeek AI] 深度分析:
📊 局势: 敌方经济领先但军事薄弱，建议快速进攻
🎯 策略: rush - 早期压制战术
💭 原因: 抓住敌方发展期弱点，一波推进
```

### 2. 智能决策
- **游戏阶段识别**: 早期/中期/后期/终局
- **资源优化**: 动态分配建造优先级
- **战术调整**: 根据局势自动切换策略
- **威胁感知**: 实时评估敌方威胁等级

### 3. 多策略系统
- **Rush (快攻)**: 早期快速爆兵压制
- **Boom (爆经济)**: 发展经济后期碾压
- **Defend (防守反击)**: 稳守待机反击
- **Attack (全力进攻)**: 军事优势全面推进

### 4. 思考过程可视化
```
📋 操作计划:
  🔥 1. 建造兵营 (优先级: 9)
  ⭐ 2. 训练3个士兵 (优先级: 8)
  📌 3. 建造麦田 (优先级: 6)
```

---

## 🔧 技术架构

### OllamaClient 类
**职责:** 与本地 Ollama API 通信

```javascript
class OllamaClient {
    constructor(baseURL = 'http://127.0.0.1:11434', model = 'deepseek-r1:8b')

    async chat(prompt, options)  // 发送推理请求
    async testConnection()        // 测试连接状态
    clearHistory()                // 清空对话历史
}
```

**API 端点:**
- `POST /v1/chat/completions` - 对话完成
- `GET /api/tags` - 获取模型列表

### LLMAIPlayer 类
**职责:** 大模型 AI 决策引擎

```javascript
class LLMAIPlayer {
    async executeTurn(game, player)           // 执行回合
    generateStateDescription(game, player)    // 生成状态描述
    buildAdvancedPrompt(game, player, state)  // 构建高级提示词
    parseAIResponse(response)                 // 解析AI响应
    displayThinking(game, decision)           // 显示思考过程
    executeDecision(game, player, decision)   // 执行决策
}
```

### 提示词工程

**系统提示:**
```
你是一个策略游戏AI专家，擅长分析游戏局势并做出最优决策。
你需要分析当前游戏状态，制定战略，并输出具体的操作指令。
```

**用户提示结构:**
```markdown
# 策略游戏AI决策任务

## 当前游戏状态
- 回合数: 15/100
- 资源: 金币50 木头80 铁60...
- 建筑: 基地1 经济5 军事2...
- 士兵数: 12

## 游戏阶段分析
**中期阶段 (15-39回合)**
- 重点：军事扩张或经济爆发
- 评估：敌方士兵8个，我方12个
- 建议：保持军事优势，适度进攻

## 战略建议
✅ 军事优势明显，建议主动进攻
💰 经济领先，可投资高级建筑

## 任务要求
请基于以上信息，制定本回合的最优策略，并输出JSON格式的操作序列...
```

**期望输出:**
```json
{
  "analysis": "我方军事和经济双优，敌方防御薄弱",
  "strategy": "attack - 全面进攻摧毁敌方基地",
  "actions": [
    {"type": "BUILD", "building": "BARRACKS", "priority": 9},
    {"type": "TRAIN", "count": 3, "priority": 8},
    {"type": "BUILD", "building": "CANNON", "priority": 7}
  ],
  "reasoning": "扩大军事优势，一波推平敌方"
}
```

---

## ⚙️ 配置说明

### 模型参数

**Temperature (温度):** `0.8`
- 影响: 创造性 vs 确定性
- 范围: 0.0 (确定) - 2.0 (随机)
- 当前: 0.8 (平衡创造性)

**Max Tokens:** `2000`
- 影响: 响应长度
- 推荐: 1000-3000

### 自定义模型

修改 `Game` 类构造函数:
```javascript
this.ollamaClient = new OllamaClient(
    'http://127.0.0.1:11434',  // Ollama URL
    'your-model-name:tag'       // 自定义模型
);
```

**支持的模型:**
- `deepseek-r1:8b` ✅ (推荐)
- `qwen2.5:14b`
- `llama3.1:8b`
- `mistral:7b`

---

## 🐛 故障排查

### 问题1: 连接失败

**症状:**
```
❌ Ollama 连接失败，请确保已启动 Ollama 服务
```

**解决方案:**
```bash
# 1. 检查 Ollama 是否运行
ps aux | grep ollama

# 2. 启动 Ollama
ollama serve

# 3. 检查端口
lsof -i :11434

# 4. 测试 API
curl http://127.0.0.1:11434/api/tags
```

### 问题2: 模型未找到

**症状:**
```
Error: model 'deepseek-r1:8b' not found
```

**解决方案:**
```bash
# 拉取模型
ollama pull deepseek-r1:8b

# 验证
ollama list
```

### 问题3: 响应超时

**症状:**
AI 思考很久没有响应

**解决方案:**
1. **降低 max_tokens**: 2000 → 1000
2. **使用更小的模型**: deepseek-r1:8b → 3b
3. **检查系统资源**: 内存 > 8GB，CPU 使用率

### 问题4: JSON 解析失败

**症状:**
```
解析AI响应失败: Unexpected token
```

**解决方案:**
- **自动降级**: AI 会自动降级到传统AI
- **优化提示词**: 已内置 JSON 格式要求
- **查看日志**: 检查 Console 查看原始响应

---

## 📊 性能优化

### 推理速度对比

| 配置 | 响应时间 | CPU使用 | 内存占用 |
|------|---------|---------|---------|
| **DeepSeek R1 8B (CPU)** | 5-15秒 | 80-100% | 6-8GB |
| **DeepSeek R1 8B (GPU)** | 1-3秒 | 20-40% | 8-10GB |
| **传统AI** | <0.5秒 | <10% | <100MB |

### 优化建议

1. **使用量化模型**
```bash
# Q4 量化版本 (更快，稍低精度)
ollama pull deepseek-r1:8b-q4
```

2. **GPU 加速** (如果有 NVIDIA GPU)
```bash
# 自动检测并使用 GPU
ollama serve
```

3. **减少 Token 数量**
```javascript
await this.client.chat(prompt, {
    temperature: 0.8,
    max_tokens: 1000  // 从 2000 减少到 1000
});
```

---

## 🎯 AI 策略分析

### 早期阶段 (1-14回合)

**目标:** 快速建立经济基础

**AI决策逻辑:**
```
if (麦田 < 3) → 建造麦田 (优先级: 10)
if (伐木场 < 2) → 建造伐木场 (优先级: 9)
if (兵营 < 1) → 建造兵营 (优先级: 8)
```

### 中期阶段 (15-39回合)

**目标:** 军事扩张或经济爆发

**AI决策逻辑:**
```
if (军事优势 > 10) → 策略: 进攻
else if (军事劣势 > 10) → 策略: 防守
else → 策略: 经济发展
```

### 后期阶段 (40-69回合)

**目标:** 决战准备

**AI决策逻辑:**
```
优先建造: 加农炮 (火力覆盖)
大量训练: 士兵 (地面部队)
目标锁定: 敌方基地
```

### 终局阶段 (70-100回合)

**目标:** 全力总攻或防守得分

**AI决策逻辑:**
```
if (军事优势) → ALL-IN 总攻
else if (建筑优势) → 防守到100回合
else → 补充建筑数量
```

---

## 🔬 高级功能

### 1. 对话历史

LLMAIPlayer 自动维护对话历史，实现上下文记忆:
```javascript
this.conversationHistory = [
    { role: 'user', content: '第1回合的决策...' },
    { role: 'assistant', content: '建造麦田...' },
    { role: 'user', content: '第2回合的决策...' },
    ...
]
```

**好处:**
- AI 能记住之前的决策
- 避免重复建造
- 战略连贯性

### 2. 降级机制

当大模型失败时，自动降级到专家级传统 AI:
```javascript
try {
    await llmAI.executeTurn(game, player);
} catch (error) {
    // 降级到传统AI
    const fallbackAI = new AIPlayer(2, 'expert');
    fallbackAI.executeTurn(game, player);
}
```

### 3. 实时调试

**浏览器控制台命令:**
```javascript
// 查看 Ollama 客户端
game.ollamaClient

// 测试连接
await game.testOllama()

// 查看对话历史
game.ollamaClient.conversationHistory

// 清空历史
game.ollamaClient.clearHistory()

// 手动调用 AI
const llmAI = new LLMAIPlayer(2, game.ollamaClient);
await llmAI.executeTurn(game, game.players[1]);
```

---

## 📝 使用示例

### 完整对战流程

```
1. 启动 Ollama
   $ ollama serve

2. 打开游戏
   - 访问 my-castle-game.html

3. 配置 AI
   - AI 设置 → AI 玩家
   - AI 引擎 → 大模型AI
   - 测试连接 → ✅ 已连接

4. 开始游戏
   - 点击"开始游戏"

5. 观察 AI 决策
   游戏日志输出:

   🚀 [大模型AI] 启动中...
   🧠 [DeepSeek AI] 正在分析局势...

   📊 局势: 早期阶段，优先发展经济
   🎯 策略: boom - 经济优先发展
   💭 原因: 建立资源优势为后期做准备

   📋 操作计划:
     🔥 1. 建造麦田
     🔥 2. 建造伐木场
     ⭐ 3. 建造兵营

   🤖 [DeepSeek AI]: 建造麦田
   🤖 [DeepSeek AI]: 建造伐木场

6. 玩家回合
   - 玩家1 手动操作

7. AI 自动执行
   - 玩家2 由 AI 自动控制
```

---

## 🔮 未来规划

### v2.6 计划功能

1. **多模型支持**
   - Claude 3.5 Sonnet (API)
   - GPT-4o (API)
   - Qwen 2.5 (本地)

2. **AI vs AI 模式**
   - 两个大模型互相对战
   - 观战模式
   - 自动解说

3. **自然语言控制**
   - 语音输入指令
   - 文字对话控制
   - AI 解释决策

4. **强化学习**
   - 自我对弈训练
   - AlphaZero 风格
   - 专属模型微调

---

## 🤝 贡献

### 提交新策略提示词

欢迎优化 AI 提示词！在 `buildAdvancedPrompt()` 方法中：

```javascript
buildAdvancedPrompt(game, player, state) {
    return `# 策略游戏AI决策任务

    // 在这里添加你的改进...

    `;
}
```

### 报告问题

如遇到问题，请提供:
1. Ollama 版本: `ollama --version`
2. 模型名称: `ollama list`
3. 错误日志: 浏览器 Console 输出
4. 游戏回合数和状态

---

## 📚 参考资料

- [Ollama 官方文档](https://github.com/ollama/ollama)
- [DeepSeek R1 模型](https://huggingface.co/deepseek-ai/DeepSeek-R1)
- [提示词工程指南](https://www.promptingguide.ai/)
- [游戏AI设计原理](https://www.gameai.com/)

---

## ⚡ 快速命令参考

```bash
# Ollama 基础命令
ollama serve                    # 启动服务
ollama pull deepseek-r1:8b      # 下载模型
ollama list                     # 列出模型
ollama run deepseek-r1:8b       # 运行模型
ollama rm deepseek-r1:8b        # 删除模型

# 测试 API
curl http://127.0.0.1:11434/api/tags

# 调用模型
curl http://127.0.0.1:11434/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "deepseek-r1:8b",
    "messages": [{"role": "user", "content": "Hello"}]
  }'
```

---

**版本:** v2.5
**最后更新:** 2025-01-03
**状态:** ✅ 已实现并测试

---

**享受与超级AI的对战！** 🎮🤖
