local SlotMachine = {}

SlotMachine.ROWS = 3
SlotMachine.COLS = 5
SlotMachine.REEL_SPEED = 800
SlotMachine.SPIN_DURATION = 2

SlotMachine.grid = {}
SlotMachine.reels = {}
SlotMachine.isSpinning = false
SlotMachine.spinTimer = 0
SlotMachine.currentSpinResults = {}

SlotMachine.position = {
    x = 0,
    y = 0,
    cellWidth = 100,
    cellHeight = 100,
    spacing = 10
}

function SlotMachine:init()
    self.position.x = love.graphics.getWidth()/2 - (self.COLS * (self.position.cellWidth + self.position.spacing))/2
    self.position.y = love.graphics.getHeight()/2 - (self.ROWS * (self.position.cellHeight + self.position.spacing))/2
    
    for row = 1, self.ROWS do
        self.grid[row] = {}
        for col = 1, self.COLS do
            self.grid[row][col] = nil
        end
    end
    
    for col = 1, self.COLS do
        self.reels[col] = {
            offset = 0,
            speed = self.REEL_SPEED + (col - 1) * 100,
            stopTime = self.SPIN_DURATION + (col - 1) * 0.3,
            stopped = true,
            symbols = {}
        }
    end
end

function SlotMachine:spin()
    if self.isSpinning then return false end
    
    self.isSpinning = true
    self.spinTimer = 0
    self.currentSpinResults = {}
    
    for col = 1, self.COLS do
        self.reels[col].offset = 0
        self.reels[col].stopped = false
        
        for row = 1, self.ROWS do
            local symbolValue = self:generateRandomSymbol()
            if not self.currentSpinResults[row] then
                self.currentSpinResults[row] = {}
            end
            self.currentSpinResults[row][col] = symbolValue
        end
    end
    
    return true
end

function SlotMachine:generateRandomSymbol()
    local Symbols = require("symbols")
    local totalWeight = 0
    for _, symbol in ipairs(Symbols.list) do
        totalWeight = totalWeight + symbol.weight
    end
    
    local random = math.random() * totalWeight
    local currentWeight = 0
    
    for _, symbol in ipairs(Symbols.list) do
        currentWeight = currentWeight + symbol.weight
        if random <= currentWeight then
            return symbol
        end
    end
    
    return Symbols.list[1]
end

function SlotMachine:update(dt)
    if not self.isSpinning then return end
    
    self.spinTimer = self.spinTimer + dt
    local allStopped = true
    
    for col = 1, self.COLS do
        local reel = self.reels[col]
        
        if not reel.stopped then
            reel.offset = reel.offset + reel.speed * dt
            
            if self.spinTimer >= reel.stopTime then
                reel.stopped = true
                reel.offset = 0
                
                for row = 1, self.ROWS do
                    self.grid[row][col] = self.currentSpinResults[row][col]
                end
            else
                allStopped = false
            end
        end
    end
    
    if allStopped then
        self.isSpinning = false
        self:calculatePayout()
    end
end

function SlotMachine:calculatePayout()
    local totalPayout = 0
    local Symbols = require("symbols")
    
    for row = 1, self.ROWS do
        for col = 1, self.COLS do
            local symbol = self.grid[row][col]
            if symbol then
                local value = symbol.value
                
                local adjacentBonus = self:calculateAdjacentBonus(row, col, symbol)
                value = value + adjacentBonus
                
                local specialBonus = Symbols:calculateSpecialEffects(self.grid, row, col, symbol)
                value = value + specialBonus
                
                totalPayout = totalPayout + value
            end
        end
    end
    
    local GameManager = require("gamemanager")
    local Audio = require("audio")
    local Effects = require("effects")
    
    if totalPayout > 0 then
        GameManager:addCoins(totalPayout)
        Audio:playWinSound(totalPayout)
        
        local centerX = self.position.x + (self.COLS * (self.position.cellWidth + self.position.spacing))/2
        local centerY = self.position.y + (self.ROWS * (self.position.cellHeight + self.position.spacing))/2
        Effects:createCoinBurst(centerX, centerY, totalPayout)
        Effects:createWinAnimation(centerX, centerY - 50, "+" .. totalPayout, {1, 1, 0, 1})
    end
    
    print("Spin complete! Payout: " .. totalPayout .. " coins")
    return totalPayout
end

function SlotMachine:calculateAdjacentBonus(row, col, symbol)
    local bonus = 0
    local directions = {
        {-1, -1}, {-1, 0}, {-1, 1},
        {0, -1},           {0, 1},
        {1, -1},  {1, 0},  {1, 1}
    }
    
    for _, dir in ipairs(directions) do
        local newRow = row + dir[1]
        local newCol = col + dir[2]
        
        if newRow >= 1 and newRow <= self.ROWS and 
           newCol >= 1 and newCol <= self.COLS then
            local adjacent = self.grid[newRow][newCol]
            if adjacent and symbol.synergies and symbol.synergies[adjacent.id] then
                bonus = bonus + symbol.synergies[adjacent.id]
            end
        end
    end
    
    return bonus
end

function SlotMachine:draw()
    love.graphics.setColor(0.2, 0.2, 0.3)
    love.graphics.rectangle("fill", 
        self.position.x - 20, 
        self.position.y - 20,
        self.COLS * (self.position.cellWidth + self.position.spacing) + 40,
        self.ROWS * (self.position.cellHeight + self.position.spacing) + 40,
        10)
    
    for row = 1, self.ROWS do
        for col = 1, self.COLS do
            local x = self.position.x + (col - 1) * (self.position.cellWidth + self.position.spacing)
            local y = self.position.y + (row - 1) * (self.position.cellHeight + self.position.spacing)
            
            love.graphics.setColor(0.1, 0.1, 0.15)
            love.graphics.rectangle("fill", x, y, self.position.cellWidth, self.position.cellHeight, 5)
            
            love.graphics.setColor(0.4, 0.4, 0.5)
            love.graphics.setLineWidth(2)
            love.graphics.rectangle("line", x, y, self.position.cellWidth, self.position.cellHeight, 5)
            
            local symbol = self.grid[row][col]
            if symbol then
                self:drawSymbol(symbol, x, y)
            elseif self.isSpinning and not self.reels[col].stopped then
                self:drawSpinningReel(col, x, y)
            end
        end
    end
    
    if self.isSpinning then
        love.graphics.setColor(1, 1, 0)
        love.graphics.print("SPINNING...", self.position.x, self.position.y - 40)
    end
end

function SlotMachine:drawSymbol(symbol, x, y)
    love.graphics.setColor(symbol.color[1], symbol.color[2], symbol.color[3])
    love.graphics.circle("fill", 
        x + self.position.cellWidth/2, 
        y + self.position.cellHeight/2, 
        30)
    
    love.graphics.setColor(1, 1, 1)
    love.graphics.printf(symbol.display, 
        x, y + self.position.cellHeight/2 - 10,
        self.position.cellWidth, "center")
    
    love.graphics.setColor(0.8, 0.8, 0.8)
    love.graphics.printf(tostring(symbol.value), 
        x, y + self.position.cellHeight - 25,
        self.position.cellWidth, "center")
end

function SlotMachine:drawSpinningReel(col, x, y)
    local reel = self.reels[col]
    local offset = math.floor(reel.offset) % self.position.cellHeight
    
    love.graphics.setScissor(x, y, self.position.cellWidth, self.position.cellHeight)
    
    for i = -1, 2 do
        local blurY = y - offset + i * self.position.cellHeight
        local alpha = 0.3 + math.random() * 0.3
        love.graphics.setColor(0.5, 0.5, 0.6, alpha)
        love.graphics.rectangle("fill", x + 10, blurY + 10, 
            self.position.cellWidth - 20, self.position.cellHeight - 20, 5)
    end
    
    love.graphics.setScissor()
end

return SlotMachine