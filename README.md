# 🏰 我的城堡 (My Castle) - 策略对战游戏

[![Game Version](https://img.shields.io/badge/version-1.0-blue.svg)](https://github.com/yourusername/my-castle)
[![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white)](https://developer.mozilla.org/en-US/docs/Web/HTML)
[![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black)](https://developer.mozilla.org/en-US/docs/Web/JavaScript)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

一个基于Web的1v1回合制策略游戏，支持人机对战和双人对战。通过建造建筑、管理资源、训练士兵来摧毁敌方基地！

![Game Screenshot](screenshot.png)

## 🎮 游戏特色

### 核心玩法
- **32×24格子棋盘** - 大型战略地图
- **12种独特建筑** - 经济、军事、防御、特殊建筑应有尽有
- **5种资源系统** - 金币、木头、铁、粗铁、麦子的生产与消耗
- **回合制策略** - 深度思考每一步，运筹帷幄
- **手动士兵控制** - 四方向移动，精准打击
- **建筑拆除机制** - 回收50%资源，灵活调整战略

### AI系统
- **4个难度级别**：简单、中等、困难、专家
- **智能决策系统**：
  - 🟢 简单AI - 随机决策，适合新手
  - 🟡 中等AI - 启发式算法，基础策略
  - 🟠 困难AI - 局势评估，威胁感知，动态防御
  - 🔴 专家AI - 深度搜索，4种动态策略（快攻/爆经济/防守反击/总攻）

### 视听体验
- 🎵 **程序化背景音乐** - Web Audio API生成
- 🔊 **中文语音播报** - Web Speech API实时播报
- 🎨 **渐变UI设计** - 现代化紫色主题
- ✨ **流畅动画** - CSS3动画和过渡效果

## 📦 快速开始

### 在线游玩
直接下载`my-castle-game.html`，用浏览器打开即可，**无需安装任何依赖**！

### 系统要求
- 现代浏览器（Chrome 90+, Firefox 88+, Safari 14+, Edge 90+）
- 屏幕分辨率：建议 1600×1000 以上
- JavaScript 已启用
- 可选：Web Speech API支持（语音功能）
- 可选：Web Audio API支持（音乐功能）

### 游戏控制

#### 基础操作
```
🖱️ 鼠标点击 - 选择建筑、放置、移动士兵
🔵 玩家1操作面板 - 左侧蓝色面板
🔴 玩家2操作面板 - 右侧红色面板（可设置为AI）
```

#### 按钮功能
| 按钮 | 功能 |
|------|------|
| 🎮 开始游戏 | 启动新游戏 |
| 🔄 重置 | 重置游戏状态 |
| 🔊/🔇 语音开/关 | 切换语音播报 |
| 🎵 音乐开/关 | 切换背景音乐 |
| ⚔️ 训练士兵 | 消耗1铁，在兵营旁生成士兵 |
| 🔨 拆除建筑 | 回收50%建造成本 |
| ❌ 取消操作 | 取消当前选择 |
| ✅ 结束回合 | 结束当前玩家回合 |

## 🏗️ 建筑系统

### 建筑列表

| 图标 | 名称 | HP | 建造成本 | 消耗 | 生产 | 特殊说明 |
|------|------|----|----|------|------|---------|
| 🏰 | 基地 | 5 | 💰50 🪵50 ⚙️50 | 🌾1 | - | 胜利目标 |
| 🌾 | 麦田 | 2 | 🪵5 | - | 🌾5 | 食物来源 |
| 🪓 | 伐木场 | 2 | 🪵5 | 🌾2 | 🪵5 | **需要森林** |
| ⛏️ | 铁矿 | 3 | 🪵10 ⚙️5 | 🌾5 | 🔩5 | 生产粗铁 |
| 🔥 | 冶铁厂 | 3 | 🪵5 ⚙️5 | 🪵1 🔩1 🌾5 | ⚙️1 | 精炼铁矿 |
| 💰 | 金矿 | 3 | ⚙️15 🪵10 | 🌾3 | 💰5 | 经济建筑 |
| ⚔️ | 兵营 | 5 | 🪵5 ⚙️10 | 🌾2 | - | 训练士兵 |
| 🧱 | 城墙 | 10 | 🪵10 ⚙️5 | - | - | 高防御 |
| 🚪 | 城门 | 7 | 🪵10 ⚙️5 | - | - | 防御入口 |
| ✨ | 魔法阵 | 4 | 🪵15 ⚙️15 💰20 | 🌾3 | - | 范围2增益 |
| 💚 | 回血核心 | 5 | 🪵20 ⚙️10 💰15 | 🌾2 💰1 | - | 范围3治疗 |
| 💣 | 加农炮 | 6 | 🪵25 ⚙️30 💰20 | 🌾3 ⚙️1 | - | 范围4自动攻击 |

### 资源图标说明
- 💰 金币 (Gold)
- 🪵 木头 (Wood)
- ⚙️ 铁 (Iron)
- 🔩 粗铁 (Raw Iron)
- 🌾 麦子 (Wheat)

## ⚔️ 军事系统

### 士兵机制
- **训练成本**：1 铁/士兵
- **容量限制**：每格最多5个士兵
- **生成位置**：兵营的上下左右相邻格子
- **移动方式**：手动控制，四个方向（⬆️⬇️⬅️➡️）
- **移动限制**：不能穿越河流

### 战斗系统

#### 士兵 vs 士兵
```
双方互相造成伤害 = ⌈己方士兵数 / 2⌉
例：3个士兵 vs 4个士兵 → 各损失2个
```

#### 士兵 vs 建筑
```
建筑受到伤害 = 进攻士兵数量
例：5个士兵攻击建筑 → 建筑-5 HP
```

#### 特殊攻击
- **加农炮自动攻击**：每回合自动攻击范围4内的敌方单位
- **回血核心自动治疗**：每回合治疗范围3内的友方建筑+1 HP

## 🎯 胜利条件

1. **主要胜利**：摧毁所有敌方基地
2. **建筑优势**：双方都失去基地时，建筑多的一方获胜
3. **回合限制**：100回合后，综合得分高者获胜
4. **完全摧毁**：摧毁敌方所有建筑

### 综合得分计算
```javascript
得分 = 建筑数×10 + 基地数×50 + 金币×1 + 木头×0.5
     + 铁×2 + 麦子×0.3 + 士兵数×5
```

## 🤖 AI技术详解

### AI难度对比

| 难度 | 思考时间 | 操作数/回合 | 核心算法 | 特点 |
|------|---------|------------|---------|------|
| 🟢 简单 | 500ms | 2 | 随机决策 | 随机建造，偶尔训练士兵 |
| 🟡 中等 | 800ms | 3 | 启发式规则 | 粮食→兵营→伐木→士兵 |
| 🟠 困难 | 1000ms | 3 | 局势评估 | 威胁感知、动态防御、阶段判断 |
| 🔴 专家 | 1500ms | 4 | 深度搜索 | 策略选择、4种战术、实时调整 |

### 专家AI策略系统

专家AI会根据局势动态选择以下策略之一：

#### ⚡ Rush (快攻)
- **触发条件**：早期且经济劣势 < -20
- **战术**：最低经济 + 快速兵营 + 疯狂爆兵
- **目标**：早期压制

#### 💰 Boom (爆经济)
- **触发条件**：经济优势 > 30 或默认策略
- **战术**：大量资源建筑 + 完整产业链
- **目标**：后期碾压

#### 🛡️ Defend (防守反击)
- **触发条件**：威胁等级 > 0.6
- **战术**：城墙 + 回血核心 + 防御士兵 + 加农炮
- **目标**：防守转进攻

#### 🔥 All-in (总攻)
- **触发条件**：后期 + 军事优势 > 10
- **战术**：全力爆兵 + 火力覆盖 + 多兵营
- **目标**：一波推平

### AI评估函数

```javascript
// 军事力量
军事力 = 士兵×5 + 兵营×10 + 加农炮×15 + 城墙×5

// 经济实力
经济力 = 金币×2 + 木头×0.5 + 铁×1.5 + 麦子×0.3
       + 金矿×20 + 麦田×5 + 伐木场×10

// 威胁等级
威胁 = 敌方士兵总数 / 距离我方基地最近距离
```

## 📚 技术架构

### 技术栈
- **HTML5** - 结构和标记
- **CSS3** - 样式、渐变、动画、Flexbox/Grid布局
- **JavaScript (ES6+)** - 游戏逻辑和状态管理
- **Web Speech API** - 中文语音播报
- **Web Audio API** - 程序化音乐生成

### 核心类

#### `Game` 类
游戏主引擎，管理游戏状态和逻辑
```javascript
- initMap() - 初始化地图和地形
- placeBuilding() - 建造建筑
- processTurn() - 回合资源计算
- handleCombat() - 战斗结算
- checkWin() - 胜利条件判断
- executeAITurn() - AI回合执行
```

#### `AIAgent` 类（已废弃）
原始双策略AI（玩家1智能进攻型、玩家2军事型）

#### `AIPlayer` 类（新）
多难度AI系统
```javascript
- easyStrategy() - 简单AI
- mediumStrategy() - 中等AI
- hardStrategy() - 困难AI
- expertStrategy() - 专家AI
- evaluateSituation() - 局势评估
- selectBestStrategy() - 策略选择
```

#### `VoiceManager` 类
语音播报管理
```javascript
- speak(text) - 播报文本
- announceRound() - 回合播报
- announceBuild() - 建造播报
- announceBattle() - 战斗播报
```

#### `AudioManager` 类
背景音乐管理
```javascript
- playBeat() - 播放节拍
- startBackgroundMusic() - 启动音乐
- stopBackgroundMusic() - 停止音乐
```

### 状态管理

```javascript
// 游戏状态
{
  rows: 32,
  cols: 24,
  map: [][], // 2D数组
  turn: number,
  currentPlayer: 1 | 2,
  gameStarted: boolean,
  aiMode: 'human' | 'ai',
  aiDifficulty: 'easy' | 'medium' | 'hard' | 'expert'
}

// 格子状态
{
  terrain: 'normal' | 'forest' | 'river',
  building: {...} | null,
  soldiers: { p1: 0-5, p2: 0-5 }
}

// 玩家状态
{
  id: 1 | 2,
  resources: { gold, wood, iron, rawIron, wheat },
  buildings: [...],
  soldiers: [...]
}
```

## 🎲 游戏策略指南

### 新手策略
1. **早期**：建造3-4个麦田保障粮食供应
2. **中期**：伐木场×2 + 铁矿×2 + 兵营×2
3. **后期**：持续训练士兵，稳步推进

### 进阶策略

#### 快攻流（Rush）
```
开局 → 2麦田 → 2兵营 → 疯狂爆兵 → 直接进攻
优点：早期压制
缺点：后期乏力
```

#### 经济流（Boom）
```
开局 → 4麦田 → 3伐木场 → 3铁矿 → 2冶铁厂 → 2金矿
→ 后期大量兵营和加农炮
优点：后期强大
缺点：早期脆弱
```

#### 龟壳流（Turtle）
```
开局 → 基础经济 → 大量城墙 → 回血核心 → 加农炮防守
→ 等待对手失误
优点：防御强
缺点：难以主动获胜
```

## 🐛 已知问题

- ~~基地数量在开始游戏时从1变成2~~ ✅ 已修复（v1.0.1）
- Web Speech API在某些浏览器可能不支持中文
- 音乐在Safari上可能需要用户交互后才能播放

## 🛠️ 开发和调试

### 控制台命令

```javascript
// 查看玩家1资源
game.players[0].resources

// 给玩家1添加资源
game.players[0].resources.gold += 100
game.players[0].resources.iron += 100
game.render()

// 检查格子状态
game.map[15][12]

// 测试语音
voiceManager.speak("测试语音")

// 切换音乐
audioManager.toggle()

// 强制检查胜利条件
game.checkWin()

// 跳到后期
game.turn = 50
```

### 性能优化
- 使用CSS类而非内联样式
- 事件委托减少监听器
- 最小化DOM更新
- 高效的2D数组遍历

## 📄 许可证

MIT License - 详见 [LICENSE](LICENSE) 文件

## 👥 贡献

欢迎提交Issue和Pull Request！

### 开发规范
1. Fork项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启Pull Request

## 🎉 致谢

- Web Speech API - 语音功能
- Web Audio API - 音乐合成
- 现代CSS - 无需图片的美观UI
- Emoji - 丰富的视觉图标

## 📞 联系方式

- 项目主页：[GitHub](https://github.com/yourusername/my-castle)
- 问题反馈：[Issues](https://github.com/yourusername/my-castle/issues)
- 作者：Laura Luo

---

**享受游戏，运筹帷幄，决胜千里！** 🏆
