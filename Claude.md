# 我的城堡 (My Castle) - Strategy Game Documentation

## Project Overview

**Game Name:** 我的城堡 (My Castle)
**Type:** 1v1 Turn-based Strategy Game
**Platform:** Web (HTML5 single file)
**Version:** 1.0
**Language:** Chinese (Simplified)

A strategic warfare game where two players compete to destroy each other's base through building construction, resource management, and military tactics.

---

## Game Features

### Core Gameplay
- **32×24 Grid Board** with strategic terrain elements
- **12 Unique Building Types** with distinct functions and purposes
- **Comprehensive Resource System** managing 5 resource types
- **Dual Play Modes:** Human vs Human or Human vs AI
- **AI Difficulty Levels:** Multiple AI strategies (Economic, Military, Intelligent Offensive)
- **Voice Narration System** using Web Speech API
- **Background Music** generated with Web Audio API
- **Building Demolition** with 50% resource recovery

### Terrain Features
- **Forest Areas:** Required for lumber mills
- **River Barriers:** Impassable terrain on map edges
- **Territory Division:** Players restricted to their respective halves

### Victory Conditions
1. Destroy all enemy bases
2. Complete building elimination
3. Building superiority (if both lose bases)
4. Score advantage after 100 turns

---

## Technical Stack

### Core Technologies
- **HTML5** - Structure and markup
- **CSS3** - Styling with gradients, animations, and flexbox/grid layouts
- **JavaScript (ES6)** - Game logic and state management
- **Web Speech API** - Voice narration in Chinese
- **Web Audio API** - Procedural background music generation

### No External Dependencies
- Zero frameworks or libraries
- Pure vanilla JavaScript implementation
- Single HTML file deployment
- Works offline after initial load

---

## Game Mechanics

### Building System

#### 12 Building Types

| Building | Icon | HP | Cost | Consumption | Production | Special |
|----------|------|----|----- |-------------|------------|---------|
| **基地 (Base)** | 🏰 | 5 | 💰50 🪵50 ⚙️50 | 🌾1 | - | Victory objective |
| **金矿 (Gold Mine)** | 💰 | 3 | ⚙️15 🪵10 | 🌾3 | 💰5 | Economic boost |
| **麦田 (Wheat Field)** | 🌾 | 2 | 🪵5 | - | 🌾5 | Food production |
| **铁矿 (Iron Mine)** | ⛏️ | 3 | 🪵10 ⚙️5 | 🌾5 | 🔩5 | Raw iron |
| **冶铁厂 (Smelter)** | 🔥 | 3 | 🪵5 ⚙️5 | 🪵1 🔩1 🌾5 | ⚙️1 | Refines iron |
| **伐木场 (Lumber Mill)** | 🪓 | 2 | 🪵5 | 🌾2 | 🪵5 | Requires forest |
| **兵营 (Barracks)** | ⚔️ | 5 | 🪵5 ⚙️10 | 🌾2 | - | Trains soldiers |
| **城墙 (Wall)** | 🧱 | 10 | 🪵10 ⚙️5 | - | - | High defense |
| **城门 (Gate)** | 🚪 | 7 | 🪵10 ⚙️5 | - | - | Defensive entry |
| **魔法阵 (Magic Circle)** | ✨ | 4 | 🪵15 ⚙️15 💰20 | 🌾3 | - | Range 2 buff |
| **回血核心 (Healing Core)** | 💚 | 5 | 🪵20 ⚙️10 💰15 | 🌾2 💰1 | - | Range 3 healing |
| **加农炮 (Cannon)** | 💣 | 6 | 🪵25 ⚙️30 💰20 | 🌾3 ⚙️1 | - | Range 4 attack |

### Resource Management

**5 Resource Types:**
- **金币 (Gold)** 💰 - Advanced buildings and special structures
- **木头 (Wood)** 🪵 - Basic construction material
- **铁 (Iron)** ⚙️ - Military and advanced buildings, soldier training
- **粗铁 (Raw Iron)** 🔩 - Intermediate material for smelting
- **麦子 (Wheat)** 🌾 - Food for building maintenance and operations

**Resource Flow:**
- Each building consumes resources per turn
- Insufficient resources cause building damage (1 HP loss per turn)
- Buildings produce resources if consumption requirements are met
- Real-time display of production (+) and consumption (-) rates

### Military System

**Soldier Mechanics:**
- Training cost: 1 Iron per soldier
- Maximum 5 soldiers per cell
- Trained at Barracks, placed in adjacent cells
- Manual movement in 4 directions (up, down, left, right)
- Cannot move through rivers

**Combat System:**
1. **Soldier vs Soldier:** Mutual damage (⌈attackers/2⌉ casualties each)
2. **Soldier vs Building:** Direct HP damage equal to soldier count
3. **Cannon Auto-Attack:** Range 4, targets enemies automatically each turn
4. **Healing Core:** Range 3, heals friendly buildings by 1 HP per turn

### Turn-Based Gameplay

**Turn Structure:**
1. **Build Phase** - Place buildings, continuous placement supported
2. **Train Phase** - Recruit soldiers at barracks
3. **Move Phase** - Manually move soldiers one at a time
4. **Demolish Phase** - Remove own buildings for 50% resource refund
5. **End Turn** - Trigger resource production/consumption and combat resolution

**Turn Counter:**
- Both players alternate turns
- One complete round = both players finish their turns
- Game tracks total rounds elapsed

---

## Architecture

### Main Classes

#### 1. **Game Class** (Lines 1093-2390)
Core game engine managing all gameplay logic.

**Key Responsibilities:**
- Map initialization and terrain generation
- Building placement and validation
- Resource calculation and distribution
- Combat resolution
- Win condition checking
- UI rendering and updates

**Important Methods:**
- `initMap()` - Generates 32×24 grid with terrain
- `placeBuilding(playerId, type, row, col)` - Building construction
- `processTurn()` - Resource production/consumption cycle
- `handleCombat(row, col, playerId)` - Combat resolution
- `checkWin()` - Victory condition evaluation
- `render()` - Board and UI updates

#### 2. **AIAgent Class** (Lines 2393-3066)
Intelligent computer opponent with multiple strategies.

**AI Strategies:**
- **Intelligent Offensive** (Player 1) - Dynamic tactical AI with situational awareness
- **Military Expansion** (Player 2) - Aggressive troop-focused strategy

**AI Capabilities:**
- Situation evaluation (military/economic advantage)
- Threat level assessment
- Game phase detection (early/mid/late)
- Dynamic strategy adjustment
- Smart target prioritization
- Resource optimization

**Key Methods:**
- `evaluateSituation(game, player)` - Comprehensive game state analysis
- `selectAttackTarget(game, player)` - Priority-based targeting system
- `calculateMilitaryPower()` / `calculateEconomicPower()` - Power assessment
- `intelligentOffensiveStrategy()` - Adaptive AI decision making

#### 3. **VoiceManager Class** (Lines 744-874)
Manages text-to-speech narration in Chinese.

**Features:**
- Queue-based speech synthesis
- Chinese voice selection (zh-CN)
- Priority announcements (interrupts queue)
- Configurable rate, pitch, and volume
- Toggle on/off functionality

**Announcement Types:**
- Round start
- Building construction
- Soldier training
- Combat events
- Building destruction
- Victory declaration

#### 4. **AudioManager Class** (Lines 880-973)
Procedural background music generator.

**Music System:**
- 120 BPM rhythm base
- Three-layer percussion:
  - Bass drum (80 Hz sine wave) - beats 1, 3
  - Snare drum (200 Hz triangle) - beats 2, 4
  - Hi-hat (800 Hz square) - every beat
- Web Audio API oscillators
- Adjustable master volume (default 0.3)

---

## Key Algorithms

### 1. Resource Production/Consumption Cycle
```javascript
processTurn() {
    for each building {
        if (has sufficient resources for consumption) {
            deduct consumption resources
            add production resources
        } else {
            building.hp -= 1  // damage from starvation
            if (hp <= 0) destroy building
        }
    }
}
```

### 2. Combat Resolution
```javascript
handleCombat(row, col, playerId) {
    // Soldier vs Soldier
    if (both sides have soldiers) {
        attackerDamage = ceil(attackers / 2)
        defenderDamage = ceil(defenders / 2)
        apply mutual casualties
    }

    // Soldier vs Building
    if (enemy building present) {
        building.hp -= soldier_count
    }
}
```

### 3. AI Situation Evaluation
```javascript
evaluateSituation(game, player) {
    militaryPower = soldiers×5 + barracks×10 + cannons×15
    economicPower = gold×2 + wood×0.5 + iron×1.5 + ...
    threatLevel = enemySoldiers / distanceToBase

    return {
        militaryAdvantage,
        economicAdvantage,
        threatLevel,
        resourceHealth
    }
}
```

### 4. Victory Score Calculation
```javascript
calculateScore(player) {
    score = 0
    score += buildings.length × 10
    score += bases.count × 50
    score += gold × 1
    score += wood × 0.5
    score += iron × 2
    score += wheat × 0.3
    score += total_soldiers × 5
    return score
}
```

### 5. Building Demolition with Refund
```javascript
demolishBuilding(row, col) {
    recoveredResources = buildingCost × 0.5  // 50% refund
    player.resources += recoveredResources
    remove building from map and player.buildings[]
}
```

---

## State Management

### Game State
```javascript
{
    rows: 32,
    cols: 24,
    map: [][], // 2D grid of cells
    turn: number,
    currentPlayer: 1 or 2,
    gameStarted: boolean,
    selectedBuilding: string | null,
    selectedSoldier: {r, c} | null,
    demolishMode: boolean
}
```

### Cell State
```javascript
{
    terrain: 'normal' | 'forest' | 'river',
    building: {
        type: string,
        player: 1 | 2,
        hp: number,
        maxHp: number,
        row: number,
        col: number
    } | null,
    soldiers: {
        p1: number, // 0-5
        p2: number  // 0-5
    }
}
```

### Player State
```javascript
{
    id: 1 | 2,
    name: string,
    resources: {
        gold: number,
        wood: number,
        iron: number,
        rawIron: number,
        wheat: number
    },
    buildings: [],
    soldiers: [],
    ai: AIAgent
}
```

---

## How to Run

### Instant Deployment
1. Download `my-castle-game.html`
2. Open directly in any modern web browser
3. No installation or build process required
4. Works on Chrome, Firefox, Safari, Edge

### System Requirements
- Modern browser with JavaScript enabled
- Web Speech API support (optional, for voice)
- Web Audio API support (optional, for music)
- Screen resolution: 1600×1000 minimum recommended

### Controls
- **Click** - Select buildings, place structures, move soldiers
- **开始游戏** - Start new game
- **重置** - Reset game state
- **🔊/🔇** - Toggle voice narration
- **🎵** - Toggle background music
- **结束回合** - End current turn
- **⚔️ 训练士兵** - Train soldier (costs 1 iron)
- **🔨 拆除建筑** - Demolish building mode
- **❌ 取消操作** - Cancel current selection

---

## AI Implementation Details

### Strategy Types

#### 1. **Intelligent Offensive AI** (Player 1)
Advanced adaptive strategy with real-time tactical analysis.

**Early Game (Turns 1-14):**
- Build 3 wheat fields for food security
- Construct 2 barracks quickly
- Establish 2 lumber mills
- Begin iron mining infrastructure
- Start soldier production

**Mid Game (Turns 15-39):**
- Lock onto high-priority targets (bases, cannons, barracks)
- Mass soldier production if military advantage
- Build cannons for ranged superiority
- Expand barracks to 3
- Balance economy and military

**Late Game (Turns 40+):**
- All-out soldier production
- Build 4+ cannons for fire coverage
- Total assault on enemy infrastructure
- Resource supplementation as needed

**Threat Response:**
- Detects enemy proximity to bases
- Emergency defense: walls, soldiers, healing cores
- Threat level = enemySoldiers / distanceToBase
- Activates at threat > 0.6

#### 2. **Military Expansion AI** (Player 2)
Aggressive rush strategy focused on early dominance.

**Strategy:**
- Minimal economy (3 wheat, 2 lumber, 2 iron mines)
- Maximum barracks (3) as fast as possible
- Continuous soldier production
- Cannon spam mid-game (3 cannons)
- Gold mining only for advanced weapons

**Priorities:**
1. Food security (minimum)
2. Barracks construction
3. Soldier training
4. Attack infrastructure
5. Overwhelming force

### Target Prioritization System

**Priority Values:**
1. BASE: 100 (highest - game winning)
2. CANNON: 90 (eliminates range threat)
3. BARRACKS: 80 (stops reinforcements)
4. GOLD_MINE: 70 (economic damage)
5. HEALING_CORE: 60 (sustain removal)
6. SMELTER: 50
7. IRON_MINE: 45
8. LUMBER_MILL: 40
9. WHEAT_FIELD: 30
10. WALL: 20
11. GATE: 15

**Selection Algorithm:**
```
Sort targets by:
1. Priority (higher first)
2. Distance to frontline (closer first)
3. HP (lower first)
```

---

## UI/UX Design

### Visual Hierarchy
- **Gradient Background** - Purple theme (667eea → 764ba2)
- **Player Color Coding:**
  - Player 1 (Blue): #3498db → #2980b9
  - Player 2 (Red): #e74c3c → #c0392b
- **Resource Icons** - Emoji-based for instant recognition
- **Building Icons** - Distinct emoji for each type

### Interaction Feedback
- **Hover Effects** - Transform and shadow changes
- **Selection Highlights:**
  - Green overlay for valid placements
  - Gold border for selected soldiers
  - Red highlight for demolition targets
  - Directional arrows for movement options
- **HP Bars** - Green progress bar at building bottom
- **Animations:**
  - Pulse effect on current player indicator
  - Slide-in victory banner
  - Smooth transitions on all interactive elements

### Accessibility
- **Visual Indicators** - Clear color-coded territories
- **Voice Narration** - Chinese TTS for game events
- **Game Log** - Scrollable text history of all actions
- **Tooltip-style Costs** - Building costs shown on buttons
- **Resource Changes** - +/- indicators with color coding

---

## Future Enhancement Ideas

### Gameplay Extensions
1. **Multiplayer Over Network**
   - WebSocket-based real-time play
   - Matchmaking system
   - Spectator mode

2. **Save/Load System**
   - LocalStorage game state persistence
   - Multiple save slots
   - Auto-save on turn end

3. **Expanded Content**
   - 5-10 new building types
   - Special unit types beyond basic soldiers
   - Hero units with unique abilities
   - Seasonal terrain effects

4. **Campaign Mode**
   - Story-driven missions
   - Progressive difficulty
   - Unlockable buildings
   - Achievement system

### Technical Improvements
1. **Performance Optimization**
   - Canvas rendering for large boards
   - Web Workers for AI calculations
   - Lazy rendering for off-screen cells

2. **Enhanced AI**
   - Machine learning opponent
   - Difficulty slider (beyond preset strategies)
   - AI personality variations
   - Cooperative AI teammates

3. **Visual Polish**
   - Particle effects for combat
   - Animated building construction
   - Weather and day/night cycles
   - Custom sound effects

4. **Accessibility**
   - Multi-language support (EN, JP, KR)
   - Colorblind modes
   - Keyboard-only controls
   - Screen reader optimization

### Community Features
1. **Replay System**
   - Record and playback games
   - Share via URL
   - Replay analysis tools

2. **Map Editor**
   - Custom terrain layouts
   - Pre-built scenarios
   - Community map sharing

3. **Statistics Dashboard**
   - Win/loss tracking
   - Strategy analytics
   - Building usage stats
   - Heatmap visualization

---

## Code Structure Reference

### File Organization
```
my-castle-game.html (single file)
├── <style> (lines 7-635)
│   ├── Global styles & resets
│   ├── Layout (flexbox/grid)
│   ├── Component styles
│   ├── Terrain & building classes
│   ├── Interaction states
│   └── Animations & transitions
│
├── <body> (lines 637-740)
│   ├── Game container
│   ├── Turn info display
│   ├── Player panels
│   ├── Game board
│   ├── Control buttons
│   ├── Game log
│   └── Victory banner
│
└── <script> (lines 742-3072)
    ├── VoiceManager class (744-874)
    ├── AudioManager class (880-973)
    ├── CONFIG constants (979-983)
    ├── BUILDINGS definitions (986-1090)
    ├── Game class (1093-2390)
    ├── AIAgent class (2393-3066)
    └── Game initialization (3069-3071)
```

### Key Constants
```javascript
CONFIG = {
    ROWS: 32,        // Board height
    COLS: 24,        // Board width
    MIDLINE: 16      // Territory divider
}
```

### Important DOM IDs
- `#gameBoard` - Main grid container
- `#gameLog` - Event history
- `#currentPlayerIndicator` - Turn display
- `#actionPanelP1` / `#actionPanelP2` - Player controls
- `#p1-resources` / `#p2-resources` - Resource displays
- `#winnerBanner` - Victory screen

---

## Development Notes

### Design Decisions
1. **Single File Architecture** - Simplifies deployment and sharing
2. **No Framework** - Reduces complexity, improves performance
3. **Emoji Icons** - Universal recognition, no image assets needed
4. **Turn-Based** - Eliminates timing/latency issues
5. **Manual Soldier Movement** - Gives players tactical control

### Performance Considerations
- Board rendering optimized with CSS classes
- Event delegation for cell clicks
- Minimal DOM updates per turn
- Efficient 2D array traversal

### Browser Compatibility
- ES6 features used (requires modern browser)
- Web Speech API (optional feature)
- Web Audio API (optional feature)
- CSS Grid and Flexbox layout
- Tested on Chrome 90+, Firefox 88+, Safari 14+

---

## Credits & License

**Developer:** Laura Luo
**Project Type:** Educational Game / Strategy Simulation
**Built With:** Vanilla JavaScript, HTML5, CSS3
**Voice:** Web Speech API (Chinese TTS)
**Music:** Procedural Web Audio API generation

**Special Thanks:**
- Web Speech API for voice capabilities
- Web Audio API for music synthesis
- Modern CSS for beautiful UI without images

---

## Quick Start Guide

### For Players
1. Open `my-castle-game.html` in browser
2. Click "开始游戏" to start
3. Use left panel (Player 1) or right panel (Player 2)
4. Select building → Click map to place
5. Click soldiers → Click arrows to move
6. Click "结束回合" when done
7. Destroy enemy base to win!

### For Developers
```javascript
// Access game instance in console
game.players[0].resources  // Check Player 1 resources
game.map[15][12]           // Inspect cell state
game.turn                   // Current turn number
voiceManager.speak("测试")  // Test voice
audioManager.toggle()       // Toggle music
```

### Debug Commands
```javascript
// Give resources (in console)
game.players[0].resources.gold += 100;
game.players[0].resources.iron += 100;
game.render();

// Force win condition check
game.checkWin();

// Skip to later game
game.turn = 50;
```

---

## Troubleshooting

### Common Issues

**Voice Not Working:**
- Check browser supports Web Speech API
- Enable microphone permissions (may be required)
- Try toggling voice off/on
- Verify system language includes Chinese

**Music Not Playing:**
- Web Audio API requires user interaction first
- Click music toggle after page loads
- Check browser console for errors
- Try different browser

**Game Lag:**
- Close other browser tabs
- Disable browser extensions
- Reduce window size
- Clear browser cache

**AI Not Moving:**
- Verify game has started
- Check if player 1 ended turn
- Inspect console for errors
- Reset game if stuck

---

## Contact & Support

For questions, bug reports, or feature suggestions:
- Review code comments in `my-castle-game.html`
- Check browser console for error messages
- Test in latest Chrome/Firefox for best compatibility

**Game Version:** 1.0
**Last Updated:** 2024
**Documentation Generated:** For Claude Code Assistant
