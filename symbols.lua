local Symbols = {}

Symbols.Rarity = {
    COMMON = "common",
    UNCOMMON = "uncommon", 
    RARE = "rare",
    LEGENDARY = "legendary"
}

Symbols.list = {
    {
        id = "cherry",
        name = "Cherry",
        display = "🍒",
        value = 1,
        rarity = Symbols.Rarity.COMMON,
        weight = 30,
        color = {0.9, 0.2, 0.3},
        description = "A sweet cherry worth 1 coin",
        synergies = {
            orange = 1,
            lemon = 1,
            farmer = 2
        }
    },
    {
        id = "orange", 
        name = "Orange",
        display = "🍊",
        value = 2,
        rarity = Symbols.Rarity.COMMON,
        weight = 25,
        color = {1.0, 0.6, 0.1},
        description = "A juicy orange worth 2 coins",
        synergies = {
            cherry = 1,
            lemon = 1,
            farmer = 2
        }
    },
    {
        id = "lemon",
        name = "Lemon",
        display = "🍋",
        value = 3,
        rarity = Symbols.Rarity.COMMON,
        weight = 25,
        color = {1.0, 0.9, 0.3},
        description = "A sour lemon worth 3 coins",
        synergies = {
            cherry = 1,
            orange = 1,
            farmer = 2
        }
    },
    {
        id = "grape",
        name = "Grape",
        display = "🍇",
        value = 4,
        rarity = Symbols.Rarity.UNCOMMON,
        weight = 20,
        color = {0.6, 0.2, 0.8},
        description = "Purple grapes worth 4 coins",
        synergies = {
            watermelon = 2,
            farmer = 3
        }
    },
    {
        id = "watermelon",
        name = "Watermelon",
        display = "🍉",
        value = 5,
        rarity = Symbols.Rarity.UNCOMMON,
        weight = 15,
        color = {0.2, 0.8, 0.4},
        description = "A big watermelon worth 5 coins",
        synergies = {
            grape = 2,
            farmer = 3
        }
    },
    {
        id = "bell",
        name = "Bell",
        display = "🔔",
        value = 10,
        rarity = Symbols.Rarity.RARE,
        weight = 10,
        color = {0.9, 0.8, 0.3},
        description = "A golden bell worth 10 coins",
        synergies = {
            bell = 5,
            seven = 10
        }
    },
    {
        id = "diamond",
        name = "Diamond",
        display = "💎",
        value = 15,
        rarity = Symbols.Rarity.RARE,
        weight = 8,
        color = {0.5, 0.8, 1.0},
        description = "A precious diamond worth 15 coins",
        synergies = {
            diamond = 10,
            miner = 15
        }
    },
    {
        id = "seven",
        name = "Lucky Seven",
        display = "7️⃣",
        value = 25,
        rarity = Symbols.Rarity.LEGENDARY,
        weight = 3,
        color = {1.0, 0.2, 0.2},
        description = "The legendary seven worth 25 coins",
        synergies = {
            seven = 25,
            bell = 10
        }
    },
    {
        id = "coin",
        name = "Coin",
        display = "🪙",
        value = 3,
        rarity = Symbols.Rarity.COMMON,
        weight = 20,
        color = {0.9, 0.7, 0.2},
        description = "A simple coin worth 3 coins",
        synergies = {
            coin = 2,
            banker = 5
        }
    },
    {
        id = "wild",
        name = "Wild",
        display = "⭐",
        value = 5,
        rarity = Symbols.Rarity.UNCOMMON,
        weight = 10,
        color = {1.0, 1.0, 0.0},
        description = "Wild card - counts as any symbol for bonuses",
        synergies = {},
        special = "wild"
    },
    {
        id = "multiplier",
        name = "Multiplier",
        display = "×2",
        value = 0,
        rarity = Symbols.Rarity.RARE,
        weight = 5,
        color = {0.9, 0.3, 0.9},
        description = "Doubles adjacent symbol values",
        synergies = {},
        special = "multiplier"
    },
    {
        id = "farmer",
        name = "Farmer",
        display = "👨‍🌾",
        value = 2,
        rarity = Symbols.Rarity.UNCOMMON,
        weight = 12,
        color = {0.4, 0.6, 0.3},
        description = "Grows adjacent fruits (+2 coins to fruit)",
        synergies = {},
        special = "farmer"
    },
    {
        id = "miner",
        name = "Miner",
        display = "⛏️",
        value = 3,
        rarity = Symbols.Rarity.UNCOMMON,
        weight = 10,
        color = {0.5, 0.4, 0.3},
        description = "Good with gems, chance to spawn diamonds",
        synergies = {
            diamond = 15
        },
        special = "miner"
    },
    {
        id = "banker",
        name = "Banker",
        display = "🏦",
        value = 1,
        rarity = Symbols.Rarity.RARE,
        weight = 8,
        color = {0.2, 0.4, 0.7},
        description = "+1 coin per 10 coins in bank",
        synergies = {
            coin = 5
        },
        special = "banker"
    },
    {
        id = "thief",
        name = "Thief",
        display = "🦹",
        value = 0,
        rarity = Symbols.Rarity.UNCOMMON,
        weight = 10,
        color = {0.3, 0.3, 0.3},
        description = "Steals 1 coin from each adjacent symbol",
        synergies = {},
        special = "thief"
    },
    {
        id = "gambler",
        name = "Gambler",
        display = "🎲",
        value = 10,
        rarity = Symbols.Rarity.UNCOMMON,
        weight = 12,
        color = {0.7, 0.2, 0.5},
        description = "50% chance to double or lose value",
        synergies = {
            seven = 10,
            gambler = 5
        },
        special = "gambler"
    }
}

function Symbols:getSymbolById(id)
    for _, symbol in ipairs(self.list) do
        if symbol.id == id then
            return symbol
        end
    end
    return nil
end

function Symbols:getSymbolsByRarity(rarity)
    local result = {}
    for _, symbol in ipairs(self.list) do
        if symbol.rarity == rarity then
            table.insert(result, symbol)
        end
    end
    return result
end

function Symbols:calculateSpecialEffects(grid, row, col, symbol)
    local bonusValue = 0
    
    if not symbol.special then
        return bonusValue
    end
    
    if symbol.special == "multiplier" then
        local directions = {
            {-1, -1}, {-1, 0}, {-1, 1},
            {0, -1},           {0, 1},
            {1, -1},  {1, 0},  {1, 1}
        }
        
        for _, dir in ipairs(directions) do
            local newRow = row + dir[1]
            local newCol = col + dir[2]
            
            if grid[newRow] and grid[newRow][newCol] then
                local adjacent = grid[newRow][newCol]
                bonusValue = bonusValue + adjacent.value
            end
        end
        
    elseif symbol.special == "thief" then
        local directions = {
            {-1, -1}, {-1, 0}, {-1, 1},
            {0, -1},           {0, 1},
            {1, -1},  {1, 0},  {1, 1}
        }
        
        for _, dir in ipairs(directions) do
            local newRow = row + dir[1]
            local newCol = col + dir[2]
            
            if grid[newRow] and grid[newRow][newCol] then
                bonusValue = bonusValue + 1
            end
        end
        
    elseif symbol.special == "banker" then
        local GameManager = require("gamemanager")
        bonusValue = math.floor(GameManager.coins / 10)
        
    elseif symbol.special == "gambler" then
        if math.random() > 0.5 then
            bonusValue = symbol.value
        else
            bonusValue = -symbol.value
        end
    end
    
    return bonusValue
end

return Symbols