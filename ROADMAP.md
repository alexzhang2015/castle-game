# 🚀 我的城堡 - 产品演进路线图

## 📋 目录
- [版本规划总览](#版本规划总览)
- [当前版本分析](#当前版本分析)
- [短期规划 (Q1-Q2 2025)](#短期规划-q1-q2-2025)
- [中期规划 (Q3-Q4 2025)](#中期规划-q3-q4-2025)
- [长期规划 (2026+)](#长期规划-2026)
- [AI大模型演进路线](#ai大模型演进路线)

---

## 📊 版本规划总览

```
当前版本: v1.0 (2024 Q4)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

v1.1 (2025 Q1) - 核心体验优化
├─ 性能优化与用户体验提升
├─ 本地存档系统
└─ 战斗可视化效果

v1.2 (2025 Q1) - 社交与竞技
├─ 在线多人对战 (WebSocket)
├─ 匹配系统
└─ 排行榜与成就系统

v2.0 (2025 Q2) - 内容大扩展
├─ 新建筑 (5-10种)
├─ 特殊单位系统
├─ 战役模式
└─ 地图编辑器

v2.5 (2025 Q3) - AI革命
├─ 大模型AI集成 (Claude/GPT)
├─ AI教练系统
└─ 自然语言控制

v3.0 (2025 Q4) - 社区生态
├─ UGC内容平台
├─ 赛事系统
├─ 直播与回放
└─ 移动端适配

v4.0 (2026+) - 元宇宙扩展
├─ 3D可视化
├─ VR/AR支持
└─ 区块链资产
```

---

## 🎯 当前版本分析 (v1.0)

### ✅ 核心优势
1. **零依赖单文件** - 部署简单，加载快速
2. **完整的游戏循环** - 建造→战斗→资源管理闭环
3. **多难度AI** - 4级难度满足不同玩家需求
4. **视听完整** - 语音+音乐提升沉浸感
5. **策略深度** - 12种建筑，多种战术组合

### 🔍 存在问题
1. **性能瓶颈** - 大规模战斗时DOM操作频繁
2. **单机限制** - 缺少联机功能，可玩性受限
3. **内容深度** - 建筑和单位种类较少
4. **AI局限性** - 基于规则的AI缺乏创造性
5. **用户留存** - 缺少进度保存和成就系统

### 📈 核心指标（假设）
- 单局游戏时长：15-30分钟
- 学习曲线：中等（5-10分钟上手）
- 策略深度：中等（3-5种主流流派）
- 重玩价值：中低（AI可预测性高）

---

## 🎯 短期规划 (Q1-Q2 2025)

### v1.1 - 核心体验优化 (2025年1月)

#### 🎨 性能优化
**优先级：高 | 工期：2周**

```javascript
// 从DOM渲染迁移到Canvas
class CanvasRenderer {
  constructor(canvas, gameState) {
    this.ctx = canvas.getContext('2d');
    this.spriteCache = new Map();
  }

  render() {
    // 清空画布
    this.ctx.clearRect(0, 0, this.width, this.height);

    // 批量绘制地形
    this.renderTerrain();

    // 批量绘制建筑
    this.renderBuildings();

    // 批量绘制单位
    this.renderUnits();
  }
}

// 使用requestAnimationFrame优化
function gameLoop() {
  update();
  render();
  requestAnimationFrame(gameLoop);
}
```

**预期效果：**
- 渲染性能提升 60%
- 支持更大地图（48×32）
- 流畅度达到 60 FPS

#### 💾 本地存档系统
**优先级：高 | 工期：1周**

```javascript
class SaveManager {
  save(slot = 1) {
    const saveData = {
      version: '1.1',
      timestamp: Date.now(),
      gameState: game.serialize(),
      playerStats: {
        gamesPlayed: 0,
        wins: 0,
        losses: 0
      }
    };

    localStorage.setItem(`save_${slot}`, JSON.stringify(saveData));
  }

  load(slot = 1) {
    const data = JSON.parse(localStorage.getItem(`save_${slot}`));
    game.deserialize(data.gameState);
  }

  autoSave() {
    setInterval(() => {
      if (game.gameStarted) {
        this.save(0); // 自动存档槽
      }
    }, 60000); // 每分钟自动保存
  }
}
```

**功能：**
- 3个手动存档槽 + 1个自动存档
- 游戏暂停/恢复
- 历史对局回放

#### ⚔️ 战斗可视化
**优先级：中 | 工期：1周**

```javascript
// 粒子效果系统
class ParticleSystem {
  createExplosion(x, y) {
    for (let i = 0; i < 20; i++) {
      particles.push({
        x, y,
        vx: Math.random() * 4 - 2,
        vy: Math.random() * 4 - 2,
        life: 30,
        color: '#ff6b00'
      });
    }
  }

  createDamageNumber(x, y, damage) {
    floatingTexts.push({
      x, y,
      text: `-${damage}`,
      life: 60,
      vy: -2,
      color: '#ff0000'
    });
  }
}
```

**效果：**
- 战斗爆炸粒子
- 浮动伤害数字
- 建筑建造动画
- 单位移动轨迹

---

### v1.2 - 社交与竞技 (2025年2-3月)

#### 🌐 在线多人对战
**优先级：极高 | 工期：4周**

**技术方案：**
```javascript
// WebSocket服务器 (Node.js)
const WebSocket = require('ws');
const wss = new WebSocket.Server({ port: 8080 });

class GameRoom {
  constructor(id) {
    this.id = id;
    this.players = [];
    this.gameState = null;
    this.maxPlayers = 2;
  }

  addPlayer(ws, playerInfo) {
    if (this.players.length >= this.maxPlayers) {
      return false;
    }

    this.players.push({
      ws,
      info: playerInfo,
      playerId: this.players.length + 1
    });

    if (this.players.length === this.maxPlayers) {
      this.startGame();
    }

    return true;
  }

  broadcast(message, exclude = null) {
    this.players.forEach(p => {
      if (p.ws !== exclude) {
        p.ws.send(JSON.stringify(message));
      }
    });
  }

  handleAction(playerId, action) {
    // 验证操作合法性
    if (!this.validateAction(playerId, action)) {
      return { error: 'Invalid action' };
    }

    // 更新游戏状态
    this.gameState.applyAction(action);

    // 广播给所有玩家
    this.broadcast({
      type: 'action',
      playerId,
      action,
      newState: this.gameState
    });
  }
}

// 房间管理器
class RoomManager {
  constructor() {
    this.rooms = new Map();
  }

  createRoom(options) {
    const roomId = generateRoomId();
    const room = new GameRoom(roomId);
    this.rooms.set(roomId, room);
    return roomId;
  }

  joinRoom(roomId, ws, playerInfo) {
    const room = this.rooms.get(roomId);
    return room ? room.addPlayer(ws, playerInfo) : false;
  }

  quickMatch(ws, playerInfo) {
    // 寻找可用房间
    for (let [id, room] of this.rooms) {
      if (room.players.length < room.maxPlayers) {
        if (room.addPlayer(ws, playerInfo)) {
          return id;
        }
      }
    }

    // 没有可用房间，创建新房间
    const roomId = this.createRoom();
    this.joinRoom(roomId, ws, playerInfo);
    return roomId;
  }
}
```

**客户端集成：**
```javascript
class OnlineGame {
  constructor() {
    this.ws = null;
    this.roomId = null;
    this.myPlayerId = null;
  }

  connect(serverUrl) {
    this.ws = new WebSocket(serverUrl);

    this.ws.onmessage = (event) => {
      const message = JSON.parse(event.data);
      this.handleMessage(message);
    };
  }

  quickMatch() {
    this.ws.send(JSON.stringify({
      type: 'quickMatch',
      playerInfo: {
        name: this.playerName,
        rating: this.rating
      }
    }));
  }

  sendAction(action) {
    this.ws.send(JSON.stringify({
      type: 'action',
      roomId: this.roomId,
      action
    }));
  }

  handleMessage(message) {
    switch (message.type) {
      case 'matchFound':
        this.roomId = message.roomId;
        this.myPlayerId = message.playerId;
        break;

      case 'action':
        game.applyAction(message.action);
        game.render();
        break;

      case 'gameOver':
        this.handleGameOver(message.result);
        break;
    }
  }
}
```

#### 🏆 排行榜与成就
**优先级：中 | 工期：2周**

```javascript
// 成就系统
const ACHIEVEMENTS = {
  FIRST_WIN: {
    id: 'first_win',
    name: '首胜',
    description: '赢得第一场胜利',
    icon: '🏆',
    points: 10
  },
  SPEED_DEMON: {
    id: 'speed_demon',
    name: '闪电战',
    description: '在15回合内获胜',
    icon: '⚡',
    points: 25
  },
  BUILDER: {
    id: 'builder',
    name: '建筑大师',
    description: '单局建造30个建筑',
    icon: '🏗️',
    points: 20
  },
  CANNON_KING: {
    id: 'cannon_king',
    name: '火炮之王',
    description: '建造10个加农炮',
    icon: '💣',
    points: 30
  },
  PERFECT_DEFENSE: {
    id: 'perfect_defense',
    name: '固若金汤',
    description: '基地未受伤害情况下获胜',
    icon: '🛡️',
    points: 50
  }
};

class AchievementSystem {
  constructor() {
    this.unlocked = new Set();
    this.load();
  }

  check(achievementId, condition) {
    if (this.unlocked.has(achievementId)) return;

    if (condition()) {
      this.unlock(achievementId);
    }
  }

  unlock(achievementId) {
    this.unlocked.add(achievementId);
    this.save();

    const achievement = ACHIEVEMENTS[achievementId];
    this.showNotification(achievement);

    // 语音播报
    voiceManager.speak(`解锁成就：${achievement.name}`);
  }
}

// ELO评分系统
class RatingSystem {
  calculateEloChange(playerRating, opponentRating, won) {
    const K = 32; // K因子
    const expectedScore = 1 / (1 + Math.pow(10, (opponentRating - playerRating) / 400));
    const actualScore = won ? 1 : 0;

    return Math.round(K * (actualScore - expectedScore));
  }

  updateRating(playerId, change) {
    const player = getPlayer(playerId);
    player.rating += change;
    player.gamesPlayed++;

    if (change > 0) player.wins++;
    else player.losses++;

    this.saveToLeaderboard(player);
  }
}
```

---

## 🚀 中期规划 (Q3-Q4 2025)

### v2.0 - 内容大扩展 (2025年4-6月)

#### 🏗️ 新建筑系统
**优先级：高 | 工期：4周**

```javascript
// 新增建筑类型
const NEW_BUILDINGS = {
  // 经济建筑
  MARKET: {
    name: '市场',
    icon: '🏪',
    hp: 4,
    cost: { gold: 30, wood: 20 },
    consume: { wheat: 2 },
    produce: { gold: 3 },
    special: 'trade_bonus' // 范围内金矿+20%产出
  },

  FARM: {
    name: '农场',
    icon: '🚜',
    hp: 3,
    cost: { wood: 15, iron: 5 },
    consume: { wood: 1 },
    produce: { wheat: 8 }, // 比麦田产量高
    special: 'irrigation' // 相邻麦田+1产出
  },

  WORKSHOP: {
    name: '工坊',
    icon: '🔧',
    hp: 4,
    cost: { wood: 20, iron: 15 },
    consume: { wheat: 3, iron: 1 },
    produce: { gold: 2, wood: 2 },
    special: 'efficiency' // 降低相邻建筑消耗10%
  },

  // 军事建筑
  ARCHER_TOWER: {
    name: '箭塔',
    icon: '🗼',
    hp: 8,
    cost: { wood: 20, iron: 15 },
    consume: { wheat: 1 },
    special: 'auto_attack_range_3' // 自动攻击，范围3
  },

  SIEGE_WORKSHOP: {
    name: '攻城工坊',
    icon: '🎯',
    hp: 5,
    cost: { wood: 30, iron: 40, gold: 25 },
    consume: { wheat: 3, iron: 2 },
    special: 'train_siege_units' // 训练攻城单位
  },

  STABLE: {
    name: '马厩',
    icon: '🐴',
    hp: 5,
    cost: { wood: 15, iron: 10, gold: 10 },
    consume: { wheat: 4 },
    special: 'train_cavalry' // 训练骑兵
  },

  // 特殊建筑
  LIBRARY: {
    name: '图书馆',
    icon: '📚',
    hp: 4,
    cost: { wood: 25, gold: 30 },
    consume: { wheat: 2, gold: 2 },
    special: 'tech_tree' // 解锁科技树
  },

  TEMPLE: {
    name: '神殿',
    icon: '⛩️',
    hp: 6,
    cost: { wood: 30, iron: 20, gold: 50 },
    consume: { wheat: 3, gold: 3 },
    special: 'morale_boost' // 范围5内单位+20%战力
  },

  PORTAL: {
    name: '传送门',
    icon: '🌀',
    hp: 3,
    cost: { wood: 40, iron: 40, gold: 60 },
    consume: { wheat: 2, gold: 5 },
    special: 'teleport' // 单位瞬移
  },

  WONDER: {
    name: '奇观',
    icon: '🏛️',
    hp: 20,
    cost: { wood: 100, iron: 100, gold: 100 },
    consume: { wheat: 5, gold: 5 },
    special: 'alternative_win' // 建成后10回合获胜
  }
};
```

#### ⚔️ 特殊单位系统
**优先级：高 | 工期：3周**

```javascript
// 单位类型
const UNIT_TYPES = {
  INFANTRY: {
    name: '步兵',
    icon: '🗡️',
    hp: 3,
    attack: 1,
    defense: 1,
    speed: 1,
    cost: { iron: 1 },
    trainAt: 'BARRACKS'
  },

  CAVALRY: {
    name: '骑兵',
    icon: '🐎',
    hp: 2,
    attack: 2,
    defense: 0,
    speed: 2, // 每回合移动2格
    cost: { iron: 2, gold: 1 },
    trainAt: 'STABLE',
    special: 'charge' // 冲锋攻击x1.5
  },

  ARCHER: {
    name: '弓箭手',
    icon: '🏹',
    hp: 1,
    attack: 1,
    defense: 0,
    range: 2, // 远程攻击
    cost: { iron: 1, wood: 1 },
    trainAt: 'BARRACKS'
  },

  CATAPULT: {
    name: '投石车',
    icon: '🎯',
    hp: 2,
    attack: 5,
    defense: 0,
    speed: 1,
    range: 3,
    cost: { iron: 3, wood: 2, gold: 2 },
    trainAt: 'SIEGE_WORKSHOP',
    special: 'siege_damage' // 对建筑伤害x2
  },

  HERO: {
    name: '英雄',
    icon: '👑',
    hp: 10,
    attack: 3,
    defense: 2,
    speed: 1,
    cost: { iron: 5, gold: 10 },
    trainAt: 'BASE',
    limit: 1, // 每方最多1个
    special: 'leadership' // 周围单位+1攻击
  }
};

// 单位系统
class Unit {
  constructor(type, player, row, col) {
    this.type = type;
    this.player = player;
    this.row = row;
    this.col = col;
    this.hp = UNIT_TYPES[type].hp;
    this.maxHp = this.hp;
    this.experience = 0;
    this.level = 1;
  }

  move(targetRow, targetCol) {
    const unitDef = UNIT_TYPES[this.type];
    const distance = Math.abs(targetRow - this.row) + Math.abs(targetCol - this.col);

    if (distance > unitDef.speed) {
      return false; // 移动距离超限
    }

    this.row = targetRow;
    this.col = targetCol;
    return true;
  }

  attack(target) {
    const unitDef = UNIT_TYPES[this.type];
    let damage = unitDef.attack;

    // 特殊能力
    if (unitDef.special === 'charge' && this.justMoved) {
      damage *= 1.5;
    }

    if (unitDef.special === 'siege_damage' && target.isBuilding) {
      damage *= 2;
    }

    target.takeDamage(damage);

    // 获得经验
    this.gainExperience(damage * 10);
  }

  gainExperience(exp) {
    this.experience += exp;

    // 升级
    while (this.experience >= this.level * 100) {
      this.levelUp();
    }
  }

  levelUp() {
    this.level++;
    this.maxHp += 1;
    this.hp = this.maxHp;

    // 语音播报
    voiceManager.speak(`${UNIT_TYPES[this.type].name}升级到${this.level}级`);
  }
}
```

#### 📖 战役模式
**优先级：中 | 工期：6周**

```javascript
// 战役系统
const CAMPAIGNS = {
  TUTORIAL: {
    name: '新手教程',
    missions: [
      {
        id: 1,
        name: '基础建设',
        description: '建造3个麦田和1个兵营',
        map: 'tutorial_1',
        objectives: [
          { type: 'build', building: 'WHEAT_FIELD', count: 3 },
          { type: 'build', building: 'BARRACKS', count: 1 }
        ],
        rewards: { gold: 50 }
      },
      {
        id: 2,
        name: '首次战斗',
        description: '训练5个士兵并摧毁敌方哨塔',
        map: 'tutorial_2',
        objectives: [
          { type: 'train', unit: 'INFANTRY', count: 5 },
          { type: 'destroy', building: 'ARCHER_TOWER', count: 1 }
        ],
        rewards: { gold: 100 }
      }
    ]
  },

  KINGDOM_WAR: {
    name: '王国战争',
    missions: [
      {
        id: 1,
        name: '边境冲突',
        description: '击败入侵的敌军',
        difficulty: 'easy',
        aiDifficulty: 'medium',
        rewards: { achievement: 'KINGDOM_DEFENDER' }
      },
      // ... 更多任务
    ]
  }
};

class CampaignManager {
  constructor() {
    this.progress = {
      currentCampaign: null,
      currentMission: 1,
      completedMissions: new Set()
    };
  }

  startMission(campaignId, missionId) {
    const mission = CAMPAIGNS[campaignId].missions.find(m => m.id === missionId);

    // 加载任务地图
    game.loadMap(mission.map);

    // 设置任务目标
    this.currentObjectives = mission.objectives;

    // 开始游戏
    game.start();
  }

  checkObjectives() {
    for (let obj of this.currentObjectives) {
      if (!this.isObjectiveComplete(obj)) {
        return false;
      }
    }

    this.completeMission();
    return true;
  }

  completeMission() {
    const mission = this.getCurrentMission();

    // 发放奖励
    this.grantRewards(mission.rewards);

    // 解锁下一关
    this.unlockNextMission();

    // 显示胜利界面
    this.showVictoryScreen();
  }
}
```

#### 🗺️ 地图编辑器
**优先级：低 | 工期：3周**

```javascript
class MapEditor {
  constructor() {
    this.currentTool = 'terrain';
    this.selectedTerrain = 'normal';
    this.customMap = this.createEmptyMap();
  }

  handleCellClick(row, col) {
    switch (this.currentTool) {
      case 'terrain':
        this.customMap[row][col].terrain = this.selectedTerrain;
        break;

      case 'building':
        this.placeBuilding(row, col, this.selectedBuilding);
        break;

      case 'spawn':
        this.setSpawnPoint(row, col, this.selectedPlayer);
        break;
    }

    this.render();
  }

  exportMap() {
    return {
      name: this.mapName,
      author: this.authorName,
      size: { rows: CONFIG.ROWS, cols: CONFIG.COLS },
      terrain: this.serializeTerrain(),
      spawnPoints: this.spawnPoints,
      initialBuildings: this.initialBuildings,
      thumbnail: this.generateThumbnail()
    };
  }

  saveToCloud() {
    const mapData = this.exportMap();

    fetch('/api/maps', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(mapData)
    }).then(response => {
      console.log('地图已上传到社区');
    });
  }
}
```

---

### v2.5 - AI革命 (2025年7-9月)

详见 [AI大模型演进路线](#ai大模型演进路线)

---

### v3.0 - 社区生态 (2025年10-12月)

#### 🎨 UGC内容平台
**优先级：高 | 工期：6周**

- 自定义地图分享
- 地图评分与评论
- 热门地图排行
- 订阅喜欢的作者

#### 🏅 赛事系统
**优先级：中 | 工期：4周**

- 每周锦标赛
- 季度大奖赛
- 观战模式
- 实时对战解说

#### 📹 直播与回放
**优先级：中 | 工期：3周**

- 对局录制
- 回放分享
- 关键回合标记
- 战术分析工具

---

## 🌟 长期规划 (2026+)

### v4.0 - 下一代体验

#### 🎮 3D可视化
- Three.js 3D渲染
- 等距视角切换
- 建筑3D模型
- 战斗特效升级

#### 🥽 VR/AR支持
- VR头显适配
- AR桌面投影
- 手势控制
- 空间音频

#### ⛓️ 区块链集成
- NFT建筑皮肤
- 代币奖励系统
- 去中心化排行榜
- 跨平台资产

---

## 🤖 AI大模型演进路线

### 阶段1：本地AI优化 (v1.x - 当前)
**状态：已完成**

```javascript
// 当前实现：基于规则的AI
- 评估函数 (军事力/经济力/威胁等级)
- 策略选择器 (rush/boom/defend/all-in)
- 启发式搜索
```

**局限性：**
- ❌ 缺乏创造性
- ❌ 无法学习玩家策略
- ❌ 固定套路容易被针对
- ❌ 无法理解复杂战术组合

---

### 阶段2：大模型API集成 (v2.5 - 2025 Q3)
**优先级：极高 | 工期：8周**

#### 方案A：Claude/GPT API调用
**适用场景：中小型用户**

```javascript
class LLMAIPlayer {
  constructor(apiKey, model = 'claude-3-5-sonnet-20250129') {
    this.apiKey = apiKey;
    this.model = model;
    this.conversationHistory = [];
  }

  async generateMove(gameState) {
    // 构建游戏状态描述
    const stateDescription = this.serializeGameState(gameState);

    // 构建prompt
    const prompt = `你是一个策略游戏AI，正在玩"我的城堡"游戏。

当前游戏状态：
${stateDescription}

你的目标是击败对手。请分析当前局势并决定下一步操作。

可用操作类型：
1. BUILD - 建造建筑 (需指定类型和位置)
2. TRAIN - 训练士兵
3. MOVE - 移动士兵
4. DEMOLISH - 拆除建筑

请用JSON格式返回你的决策，例如：
{
  "analysis": "当前局势分析...",
  "strategy": "采用的策略...",
  "actions": [
    { "type": "BUILD", "building": "BARRACKS", "position": [10, 12] },
    { "type": "TRAIN", "count": 2 }
  ],
  "reasoning": "选择这些操作的原因..."
}`;

    // 调用Claude API
    const response = await fetch('https://api.anthropic.com/v1/messages', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': this.apiKey,
        'anthropic-version': '2023-06-01'
      },
      body: JSON.stringify({
        model: this.model,
        max_tokens: 4096,
        messages: [
          ...this.conversationHistory,
          { role: 'user', content: prompt }
        ]
      })
    });

    const result = await response.json();
    const decision = JSON.parse(result.content[0].text);

    // 保存对话历史
    this.conversationHistory.push(
      { role: 'user', content: prompt },
      { role: 'assistant', content: result.content[0].text }
    );

    // 显示AI思考过程
    game.log(`🧠 [大模型AI] 分析: ${decision.analysis}`);
    game.log(`🎯 [大模型AI] 策略: ${decision.strategy}`);

    return decision.actions;
  }

  serializeGameState(state) {
    return `
回合数: ${state.turn}
当前玩家: ${state.currentPlayer}

玩家2资源:
- 金币: ${state.players[1].resources.gold}
- 木头: ${state.players[1].resources.wood}
- 铁: ${state.players[1].resources.iron}
- 麦子: ${state.players[1].resources.wheat}

玩家2建筑: ${state.players[1].buildings.map(b =>
  `${BUILDINGS[b.type].name}(${b.row},${b.col},HP:${b.hp})`
).join(', ')}

玩家1建筑: ${state.players[0].buildings.map(b =>
  `${BUILDINGS[b.type].name}(${b.row},${b.col},HP:${b.hp})`
).join(', ')}

士兵分布: ${this.serializeSoldiers(state.map)}

地形信息: ${this.serializeTerrain(state.map)}
`;
  }

  async executeTurn(game, player) {
    try {
      // 显示思考指示器
      game.log('🤖 [大模型AI] 深度思考中...');

      // 获取AI决策
      const actions = await this.generateMove(game.serialize());

      // 执行操作
      for (let action of actions) {
        await this.executeAction(game, player, action);
        await sleep(500); // 延迟，让玩家看清操作
      }

    } catch (error) {
      console.error('大模型AI错误:', error);
      // 降级到传统AI
      const fallbackAI = new AIPlayer(player.id, 'expert');
      fallbackAI.executeTurn(game, player);
    }
  }
}
```

**成本估算：**
```
Claude 3.5 Sonnet:
- 输入: $3 / 百万token
- 输出: $15 / 百万token

单局游戏（30回合）估算：
- 每回合输入: ~1000 tokens (游戏状态)
- 每回合输出: ~500 tokens (决策)
- 单局总计: 45,000 tokens

单局成本: $0.10 - $0.15
月活10,000用户，每人10局: $10,000 - $15,000/月
```

**优化方案：**
```javascript
// 1. 缓存常见局面
class AICache {
  constructor() {
    this.cache = new Map();
  }

  getKey(gameState) {
    // 简化状态，相似局面使用相同key
    return JSON.stringify({
      turn: Math.floor(gameState.turn / 5) * 5, // 5回合归一档
      resources: this.normalizeResources(gameState.player.resources),
      buildingCounts: this.getBuildingCounts(gameState.player),
      threatLevel: this.calculateThreat(gameState)
    });
  }

  get(gameState) {
    return this.cache.get(this.getKey(gameState));
  }

  set(gameState, decision) {
    this.cache.set(this.getKey(gameState), decision);
  }
}

// 2. 批量处理
class BatchAI {
  async processBatch(gameStates) {
    // 合并多个请求到一个API调用
    const batchPrompt = gameStates.map((state, i) =>
      `游戏${i+1}:\n${this.serializeGameState(state)}\n`
    ).join('\n---\n');

    // 单次调用返回多个决策
    const response = await this.callAPI(batchPrompt);
    return this.parseBatchResponse(response);
  }
}
```

---

### 阶段3：本地小模型部署 (v2.6 - 2025 Q4)
**优先级：高 | 工期：10周**

#### 技术方案：WebLLM + Llama

```javascript
// 使用WebLLM在浏览器中运行小模型
import * as webllm from "@mlc-ai/web-llm";

class LocalLLMAI {
  constructor() {
    this.engine = null;
    this.modelId = "Llama-3.2-3B-Instruct-q4f16_1-MLC"; // 3B参数量
  }

  async initialize() {
    this.engine = await webllm.CreateMLCEngine(this.modelId, {
      initProgressCallback: (progress) => {
        console.log(`模型加载: ${progress.text}`);
      }
    });

    console.log('本地AI模型加载完成');
  }

  async generateMove(gameState) {
    const prompt = this.buildPrompt(gameState);

    const response = await this.engine.chat.completions.create({
      messages: [{ role: "user", content: prompt }],
      temperature: 0.7,
      max_tokens: 512
    });

    const decision = JSON.parse(response.choices[0].message.content);
    return decision.actions;
  }
}
```

**优势：**
- ✅ 零API成本
- ✅ 隐私保护（数据不出浏览器）
- ✅ 离线可用
- ✅ 低延迟

**挑战：**
- ⚠️ 首次加载需下载模型（~2GB）
- ⚠️ 需要较好的设备性能
- ⚠️ 推理速度较慢（CPU：10-20秒/回合）
- ⚠️ 智能程度低于大模型

---

### 阶段4：强化学习自训练 (v3.5 - 2026 Q2)
**优先级：中 | 工期：16周**

#### 技术方案：AlphaZero风格

```python
# 服务器端训练（Python + PyTorch）
import torch
import torch.nn as nn

class CastleNet(nn.Module):
    """神经网络：评估局面 + 策略输出"""
    def __init__(self):
        super().__init__()

        # 卷积层：提取地图特征
        self.conv_layers = nn.Sequential(
            nn.Conv2d(20, 64, kernel_size=3, padding=1),  # 20通道：地形+建筑+单位
            nn.ReLU(),
            nn.Conv2d(64, 128, kernel_size=3, padding=1),
            nn.ReLU(),
            nn.Conv2d(128, 256, kernel_size=3, padding=1),
            nn.ReLU()
        )

        # 策略头：输出每个操作的概率
        self.policy_head = nn.Sequential(
            nn.Conv2d(256, 2, kernel_size=1),
            nn.Flatten(),
            nn.Linear(2 * 32 * 24, 1024),
            nn.Softmax(dim=1)
        )

        # 价值头：评估当前局面
        self.value_head = nn.Sequential(
            nn.Conv2d(256, 1, kernel_size=1),
            nn.Flatten(),
            nn.Linear(32 * 24, 256),
            nn.ReLU(),
            nn.Linear(256, 1),
            nn.Tanh()  # 输出[-1, 1]，表示胜率
        )

    def forward(self, state):
        features = self.conv_layers(state)
        policy = self.policy_head(features)
        value = self.value_head(features)
        return policy, value

class MCTSPlayer:
    """蒙特卡洛树搜索玩家"""
    def __init__(self, model, simulations=800):
        self.model = model
        self.simulations = simulations

    def search(self, state):
        root = Node(state)

        for _ in range(self.simulations):
            node = root
            search_path = [node]

            # 选择
            while node.is_expanded():
                action, node = self.select_child(node)
                search_path.append(node)

            # 扩展
            if not node.is_terminal():
                policy, value = self.model(node.state)
                node.expand(policy)
            else:
                value = node.reward

            # 回溯
            for node in reversed(search_path):
                node.value_sum += value
                node.visit_count += 1
                value = -value  # 翻转价值（对手视角）

        # 返回最佳动作
        return max(root.children, key=lambda c: c.visit_count).action

# 自我对弈生成训练数据
class SelfPlay:
    def __init__(self, model):
        self.model = model

    def play_game(self):
        game = Game()
        states = []
        policies = []

        while not game.is_over():
            # MCTS搜索
            mcts = MCTSPlayer(self.model)
            action_probs = mcts.get_action_probs(game.state)

            # 保存训练数据
            states.append(game.state)
            policies.append(action_probs)

            # 执行动作
            action = np.random.choice(len(action_probs), p=action_probs)
            game.make_move(action)

        # 游戏结束，生成标签
        winner = game.get_winner()
        values = [winner if i % 2 == 0 else -winner
                  for i in range(len(states))]

        return states, policies, values

# 训练循环
def train():
    model = CastleNet()
    optimizer = torch.optim.Adam(model.parameters(), lr=0.001)

    for iteration in range(1000):
        # 自我对弈生成数据
        games_data = []
        for _ in range(100):  # 100局游戏
            game_data = SelfPlay(model).play_game()
            games_data.append(game_data)

        # 训练模型
        for epoch in range(10):
            for states, policies, values in games_data:
                # 前向传播
                pred_policy, pred_value = model(states)

                # 损失函数
                policy_loss = -torch.sum(policies * torch.log(pred_policy))
                value_loss = torch.sum((values - pred_value) ** 2)
                loss = policy_loss + value_loss

                # 反向传播
                optimizer.zero_grad()
                loss.backward()
                optimizer.step()

        # 评估新模型
        if iteration % 10 == 0:
            win_rate = evaluate_against_baseline(model)
            print(f'迭代 {iteration}: 胜率 {win_rate:.2%}')

            if win_rate > 0.55:
                save_model(model, f'model_v{iteration}.pth')
```

**部署到游戏：**
```javascript
// 加载训练好的模型（转换为ONNX后用ONNX Runtime Web运行）
class RLAIPlayer {
  async initialize() {
    this.session = await ort.InferenceSession.create('castle_ai_v100.onnx');
  }

  async generateMove(gameState) {
    // 转换游戏状态为张量
    const stateTensor = this.encodeState(gameState);

    // 推理
    const results = await this.session.run({
      input: stateTensor
    });

    // 解析输出
    const policy = results.policy.data;
    const value = results.value.data[0];

    // 选择动作
    const action = this.sampleAction(policy);

    return this.decodeAction(action);
  }
}
```

**性能指标（预期）：**
- 训练时间：2-4周（8x A100 GPU）
- 自我对弈：100,000+ 局
- 最终水平：超越专家AI，接近顶级人类玩家
- 推理速度：< 1秒/回合（ONNX Runtime）

---

### 阶段5：AI教练系统 (v3.0 - 2026 Q1)
**优先级：中 | 工期：6周**

```javascript
class AICoach {
  async analyzeTurn(gameState, playerAction) {
    const prompt = `你是一个游戏教练，分析玩家的操作。

玩家刚才执行了：${playerAction}

当前局势：${this.serializeGameState(gameState)}

请分析：
1. 这个操作是否合理？
2. 有没有更好的选择？
3. 给出战术建议

用简洁的中文回答，不超过100字。`;

    const response = await callLLM(prompt);

    // 显示教练建议
    this.showCoachTip(response);
  }

  async requestHint() {
    const prompt = `玩家请求提示。当前局势：...

请给出3个可行的操作建议。`;

    const hints = await callLLM(prompt);
    return hints;
  }

  async postGameAnalysis(gameHistory) {
    const prompt = `分析这局游戏，找出玩家的失误和亮点操作。

游戏记录：${JSON.stringify(gameHistory)}

请生成一份战报。`;

    const report = await callLLM(prompt);
    this.showReport(report);
  }
}
```

---

### 阶段6：自然语言控制 (v3.5 - 2026 Q3)
**优先级：低 | 工期：8周**

```javascript
class VoiceCommander {
  async processVoiceCommand(audioBlob) {
    // 1. 语音转文字
    const text = await this.speechToText(audioBlob);

    // 2. 理解意图
    const intent = await this.parseIntent(text);

    // 3. 执行命令
    this.executeCommand(intent);
  }

  async parseIntent(text) {
    const prompt = `玩家说："${text}"

请解析玩家想执行的游戏操作。可能的操作：
- 建造建筑：如"在(10,12)建造兵营"
- 训练士兵："训练3个士兵"
- 移动单位："把士兵移到(15,10)"
- 查询信息："我有多少金币？"

返回JSON格式：
{
  "action": "BUILD | TRAIN | MOVE | QUERY",
  "parameters": {...}
}`;

    const response = await callLLM(prompt);
    return JSON.parse(response);
  }

  executeCommand(intent) {
    switch (intent.action) {
      case 'BUILD':
        game.placeBuilding(
          game.currentPlayer,
          intent.parameters.building,
          intent.parameters.row,
          intent.parameters.col
        );
        voiceManager.speak('建造完成');
        break;

      case 'QUERY':
        const answer = this.queryGameState(intent.parameters.question);
        voiceManager.speak(answer);
        break;
    }
  }
}
```

---

## 📊 技术选型对比

### AI方案对比

| 方案 | 成本 | 性能 | 延迟 | 离线 | 实现难度 | 推荐度 |
|------|------|------|------|------|---------|--------|
| **规则AI（当前）** | 免费 | 中 | <100ms | ✅ | 低 | ⭐⭐⭐ |
| **Claude API** | 高 | 极高 | 1-3s | ❌ | 低 | ⭐⭐⭐⭐ |
| **本地小模型** | 免费 | 中高 | 5-10s | ✅ | 中 | ⭐⭐⭐⭐ |
| **强化学习** | 高（训练） | 极高 | <1s | ✅ | 极高 | ⭐⭐⭐⭐⭐ |

### 推荐实施路径

```
v2.5: Claude API (快速验证大模型可行性)
  ↓
v2.6: 本地小模型 (降低成本，支持离线)
  ↓
v3.5: 强化学习 (长期投资，最强AI)
  ↓
v4.0: 混合方案 (API教练 + 本地对战AI + RL高级模式)
```

---

## 🎯 成功指标 (KPI)

### v1.x 指标
- [ ] DAU > 1,000
- [ ] 平均会话时长 > 15分钟
- [ ] 次日留存率 > 40%

### v2.x 指标
- [ ] 在线对战占比 > 60%
- [ ] UGC地图数量 > 500
- [ ] 社区活跃度（评论/点赞） > 5000/周

### v3.x 指标
- [ ] 月活用户 > 50,000
- [ ] 付费转化率 > 5%
- [ ] 锦标赛参与率 > 20%

---

## 💰 商业化策略

### 免费增值模式

**免费内容：**
- 核心游戏
- 本地AI对战
- 基础排行榜
- 社区地图（浏览）

**付费内容：**
- 高级AI（大模型API加持）
- 无限制UGC上传
- 锦标赛报名费
- 建筑皮肤/特效
- 去广告

### 定价方案
- 月卡：$4.99 (AI额度100局 + 高级功能)
- 季卡：$12.99 (AI额度500局 + 高级功能)
- 年卡：$39.99 (AI无限 + 所有功能)

---

**本路线图将根据用户反馈和技术发展持续更新。**

_最后更新: 2025-01-03_
