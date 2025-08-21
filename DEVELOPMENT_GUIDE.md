# Lucky Rogue - Development Guide

## Game Overview
Lucky Rogue is a roguelike slot machine game inspired by "Luck be a Landlord". Players spin a slot machine to earn coins while managing rent payments that increase over time. The game combines slot machine mechanics with roguelike progression and strategic symbol synergies.

## Core Game Mechanics

### 1. Slot Machine System
- **3x5 Grid**: Standard slot layout with 15 symbol positions
- **Spin Mechanics**: Each spin costs nothing but time passes
- **Symbol Evaluation**: Symbols generate coins based on their value and adjacent synergies
- **Animation System**: Smooth reel spinning and symbol reveal animations

### 2. Economy System
- **Coins**: Primary currency earned from spins
- **Rent**: Periodic payment requirement that increases each floor
- **Floor Progression**: Successfully paying rent advances to next floor with higher stakes
- **Game Over**: Failure to pay rent ends the run

### 3. Symbol System

#### Base Symbols
- **Cherry** (Common): 1 coin
- **Orange** (Common): 2 coins
- **Lemon** (Common): 3 coins
- **Grape** (Uncommon): 4 coins
- **Watermelon** (Uncommon): 5 coins
- **Bell** (Rare): 10 coins
- **Diamond** (Rare): 15 coins
- **Seven** (Legendary): 25 coins

#### Special Symbols
- **Wild**: Counts as any symbol for adjacent bonuses
- **Multiplier**: 2x adjacent symbol values
- **Thief**: Steals 1 coin from each adjacent symbol, adds to self
- **Farmer**: Grows adjacent fruit symbols (+1 coin to their base value)
- **Miner**: Has chance to spawn gems in empty adjacent slots
- **Banker**: +1 coin for every 10 coins in your bank
- **Gambler**: 50% chance to double or lose its value

### 4. Progression Systems

#### Symbol Shop
- Between floors, spend coins to:
  - Add new symbols to the machine
  - Remove unwanted symbols
  - Reroll shop offerings
  - Buy items/upgrades

#### Items & Upgrades
- **Permanent Upgrades**: Affect all future spins
  - Lucky Clover: +10% chance for rare symbols
  - Golden Frame: +1 coin to all payouts
  - Time Extension: More spins before rent due
  
- **Consumable Items**: One-time use effects
  - Reroll Token: Free shop reroll
  - Insurance: Survive one failed rent payment
  - Mega Spin: Next spin guaranteed rare symbol

#### Synergy System
- Symbols gain bonuses from adjacent symbols
- Build combos like:
  - Fruit Salad: All fruits adjacent to each other
  - Lucky Seven: Three sevens in a row
  - Diamond Mine: Miner next to diamonds
  
### 5. Meta Progression
- **Unlockables**: New symbols and items unlock between runs
- **Achievement System**: Complete challenges to unlock content
- **Statistics Tracking**: Best run, total coins earned, etc.

## Technical Architecture

### Scene Structure
```
Main.tscn (Root)
├── UI/
│   ├── HUD.tscn (Coins, Rent, Timer)
│   ├── SlotMachine.tscn
│   ├── Shop.tscn
│   └── GameOver.tscn
├── Systems/
│   ├── GameManager.gd
│   ├── EconomyManager.gd
│   ├── SymbolManager.gd
│   └── SaveManager.gd
└── Data/
    ├── Symbols/
    ├── Items/
    └── Upgrades/
```

### Core Components

#### GameManager.gd
- Main game loop
- State management (Playing, Shopping, GameOver)
- Floor progression
- Save/Load functionality

#### SlotMachine.gd
- Reel spinning logic
- Symbol grid management
- Payout calculation
- Animation controller

#### Symbol.gd (Resource)
- Base symbol class
- Properties: value, rarity, sprite
- Virtual methods for special effects

#### EconomyManager.gd
- Coin tracking
- Rent calculation
- Transaction processing

### Data Structure

#### Symbol Resource
```gdscript
extends Resource
class_name Symbol

@export var name: String
@export var base_value: int
@export var rarity: Rarity
@export var texture: Texture2D
@export var description: String

enum Rarity {
    COMMON,
    UNCOMMON,
    RARE,
    LEGENDARY
}
```

#### Save Data
```gdscript
var save_data = {
    "current_floor": 1,
    "coins": 0,
    "symbols": [],
    "items": [],
    "unlocks": [],
    "stats": {}
}
```

## Development Phases

### Phase 1: Core Mechanics (Week 1-2)
- [ ] Basic slot machine with 3x5 grid
- [ ] Simple symbols (numbers/fruits)
- [ ] Spin animation
- [ ] Basic payout calculation
- [ ] Coin counter UI

### Phase 2: Economy & Progression (Week 3-4)
- [ ] Rent system with timer
- [ ] Floor progression
- [ ] Basic shop between floors
- [ ] Add/remove symbols from machine
- [ ] Game over screen

### Phase 3: Special Symbols & Synergies (Week 5-6)
- [ ] Implement special symbol types
- [ ] Adjacent symbol bonuses
- [ ] Synergy combinations
- [ ] Visual effects for combos

### Phase 4: Items & Upgrades (Week 7-8)
- [ ] Item system implementation
- [ ] Permanent upgrades
- [ ] Consumable items
- [ ] Shop UI improvements

### Phase 5: Polish & Meta (Week 9-10)
- [ ] Save system
- [ ] Unlockable content
- [ ] Achievement system
- [ ] Sound effects and music
- [ ] Particle effects
- [ ] UI animations

### Phase 6: Balance & Testing (Week 11-12)
- [ ] Difficulty curve tuning
- [ ] Symbol value balancing
- [ ] Rent scaling adjustments
- [ ] Bug fixes
- [ ] Performance optimization

## Art Style Guide
- **Visual Style**: Colorful, casino-inspired with roguelike elements
- **Color Palette**: Rich purples, golds, and jewel tones
- **UI Design**: Clean, readable with subtle animations
- **Symbol Art**: Bold, iconic designs that read well at small sizes

## Sound Design
- **Spin Sounds**: Mechanical reel sounds
- **Win Sounds**: Cascading coins, celebration chimes
- **Music**: Upbeat casino jazz with roguelike intensity
- **UI Feedback**: Subtle clicks and confirmation sounds

## Performance Targets
- **FPS**: Stable 60 FPS on mid-range hardware
- **Load Times**: < 2 seconds for scene transitions
- **Memory**: < 500MB RAM usage
- **Save Files**: < 1MB per save slot

## Testing Checklist
- [ ] All symbols payout correctly
- [ ] Synergies calculate properly
- [ ] Shop transactions work
- [ ] Save/Load preserves game state
- [ ] Animations play smoothly
- [ ] No memory leaks during extended play
- [ ] Balance feels fair but challenging
- [ ] Tutorial explains core mechanics

## Future Features (Post-Launch)
- Daily challenges
- Endless mode
- Symbol crafting system
- Boss symbols with special rules
- Multiplayer competitions
- Steam achievements integration
- Mobile port considerations