# Lucky Rogue

A roguelike slot machine game inspired by "Luck be a Landlord", built with Love2D.

## About

Lucky Rogue combines the addictive mechanics of slot machines with roguelike progression and strategic decision-making. Spin to earn coins, pay your ever-increasing rent, and build powerful symbol synergies to survive as long as possible.

## Features

- 🎰 Classic slot machine mechanics with a roguelike twist
- 💰 Economic management - balance earnings vs. rent payments
- 🎲 Diverse symbol types with unique abilities and synergies
- 📈 Progressive difficulty across multiple floors
- 🛍️ Strategic shop system for customizing your slot machine
- 💾 Save/Load system with quick save support (F5/F9)
- ✨ Particle effects and animations
- 🔊 Dynamic procedural audio generation

## Getting Started

### Requirements
- [Love2D 11.5](https://love2d.org/) or later

### Running the Game
```bash
# From the project directory
love .
```
Or drag the game folder onto the Love2D executable.

## Controls

- **SPACE**: Start game / Spin slot machine
- **S**: Open shop (during gameplay)
- **R**: Pay rent (when no spins remaining)
- **F5**: Quick save
- **F9**: Quick load
- **ESC**: Quit game
- **Mouse**: Click UI buttons

## Project Structure

```
lucky-rogue/
├── main.lua         # Main game entry point
├── conf.lua         # Love2D configuration
├── gamemanager.lua  # Game state and logic
├── slotmachine.lua  # Slot machine mechanics
├── symbols.lua      # Symbol definitions and synergies
├── ui.lua           # User interface
├── audio.lua        # Sound system
├── effects.lua      # Visual effects
├── savemanager.lua  # Save/load system
├── assets/          # Art, audio, and fonts
└── docs/            # Additional documentation
```

## Symbol Types

### Base Symbols
- 🍒 Cherry (1 coin)
- 🍊 Orange (2 coins)
- 🍋 Lemon (3 coins)
- 🍇 Grape (4 coins)
- 🍉 Watermelon (5 coins)
- 🔔 Bell (10 coins)
- 💎 Diamond (15 coins)
- 7️⃣ Lucky Seven (25 coins)

### Special Symbols
- ⭐ Wild - Counts as any symbol for bonuses
- ×2 Multiplier - Doubles adjacent values
- 👨‍🌾 Farmer - Grows adjacent fruits
- ⛏️ Miner - Good with gems
- 🏦 Banker - +1 coin per 10 in bank
- 🦹 Thief - Steals from adjacent symbols
- 🎲 Gambler - 50% chance to double or lose

## Development

See [DEVELOPMENT_GUIDE.md](DEVELOPMENT_GUIDE.md) for detailed information about the game design, architecture, and development roadmap.

## Contributing

This project is in active development. Feel free to open issues for bugs or feature suggestions.

## License

TBD

## Acknowledgments

- Inspired by "Luck be a Landlord" by TrampolineTales
- Built with Love2D Framework