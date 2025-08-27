local SaveManager = {}

SaveManager.saveDirectory = "saves"
SaveManager.currentSlot = 1
SaveManager.maxSlots = 3

function SaveManager:init()
    local info = love.filesystem.getInfo(self.saveDirectory)
    if not info then
        love.filesystem.createDirectory(self.saveDirectory)
    end
end

function SaveManager:getSaveFilePath(slot)
    slot = slot or self.currentSlot
    return self.saveDirectory .. "/save_" .. slot .. ".lua"
end

function SaveManager:save(slot)
    slot = slot or self.currentSlot
    local GameManager = require("gamemanager")
    local SlotMachine = require("slotmachine")
    
    local saveData = {
        version = "1.0",
        timestamp = os.time(),
        gameData = {
            currentState = GameManager.currentState,
            currentFloor = GameManager.currentFloor,
            coins = GameManager.coins,
            rentAmount = GameManager.rentAmount,
            spinsRemaining = GameManager.spinsRemaining
        },
        slotData = {
            grid = {}
        },
        statistics = {
            totalCoinsEarned = GameManager.totalCoinsEarned or 0,
            totalSpins = GameManager.totalSpins or 0,
            highestFloor = GameManager.highestFloor or 1,
            playTime = GameManager.playTime or 0
        }
    }
    
    for row = 1, SlotMachine.ROWS do
        saveData.slotData.grid[row] = {}
        for col = 1, SlotMachine.COLS do
            local symbol = SlotMachine.grid[row][col]
            if symbol then
                saveData.slotData.grid[row][col] = symbol.id
            end
        end
    end
    
    local serialized = self:serialize(saveData)
    local filePath = self:getSaveFilePath(slot)
    
    local success, message = love.filesystem.write(filePath, serialized)
    
    if success then
        print("Game saved to slot " .. slot)
        return true
    else
        print("Failed to save game: " .. message)
        return false
    end
end

function SaveManager:load(slot)
    slot = slot or self.currentSlot
    local filePath = self:getSaveFilePath(slot)
    
    local info = love.filesystem.getInfo(filePath)
    if not info then
        print("No save file found in slot " .. slot)
        return false
    end
    
    local contents, size = love.filesystem.read(filePath)
    if not contents then
        print("Failed to read save file")
        return false
    end
    
    local success, saveData = pcall(loadstring("return " .. contents))
    if not success then
        print("Failed to parse save file")
        return false
    end
    
    local GameManager = require("gamemanager")
    local SlotMachine = require("slotmachine")
    local Symbols = require("symbols")
    
    GameManager.currentState = saveData.gameData.currentState
    GameManager.currentFloor = saveData.gameData.currentFloor
    GameManager.coins = saveData.gameData.coins
    GameManager.rentAmount = saveData.gameData.rentAmount
    GameManager.spinsRemaining = saveData.gameData.spinsRemaining
    
    if saveData.statistics then
        GameManager.totalCoinsEarned = saveData.statistics.totalCoinsEarned
        GameManager.totalSpins = saveData.statistics.totalSpins
        GameManager.highestFloor = saveData.statistics.highestFloor
        GameManager.playTime = saveData.statistics.playTime
    end
    
    for row = 1, SlotMachine.ROWS do
        for col = 1, SlotMachine.COLS do
            local symbolId = saveData.slotData.grid[row] and saveData.slotData.grid[row][col]
            if symbolId then
                SlotMachine.grid[row][col] = Symbols:getSymbolById(symbolId)
            else
                SlotMachine.grid[row][col] = nil
            end
        end
    end
    
    print("Game loaded from slot " .. slot)
    return true
end

function SaveManager:deleteSave(slot)
    slot = slot or self.currentSlot
    local filePath = self:getSaveFilePath(slot)
    
    local success = love.filesystem.remove(filePath)
    if success then
        print("Save deleted from slot " .. slot)
        return true
    else
        print("Failed to delete save from slot " .. slot)
        return false
    end
end

function SaveManager:hasSave(slot)
    slot = slot or self.currentSlot
    local filePath = self:getSaveFilePath(slot)
    local info = love.filesystem.getInfo(filePath)
    return info ~= nil
end

function SaveManager:getSaveInfo(slot)
    slot = slot or self.currentSlot
    local filePath = self:getSaveFilePath(slot)
    
    local info = love.filesystem.getInfo(filePath)
    if not info then
        return nil
    end
    
    local contents = love.filesystem.read(filePath)
    if not contents then
        return nil
    end
    
    local success, saveData = pcall(loadstring("return " .. contents))
    if not success then
        return nil
    end
    
    return {
        slot = slot,
        timestamp = saveData.timestamp,
        floor = saveData.gameData.currentFloor,
        coins = saveData.gameData.coins,
        version = saveData.version
    }
end

function SaveManager:serialize(t)
    local result = "{\n"
    for k, v in pairs(t) do
        result = result .. "  [" .. self:serializeValue(k) .. "] = " .. self:serializeValue(v) .. ",\n"
    end
    result = result .. "}"
    return result
end

function SaveManager:serializeValue(v)
    local t = type(v)
    if t == "string" then
        return string.format("%q", v)
    elseif t == "number" or t == "boolean" then
        return tostring(v)
    elseif t == "table" then
        return self:serialize(v)
    else
        return "nil"
    end
end

function SaveManager:autoSave()
    return self:save(self.currentSlot)
end

function SaveManager:getQuickSaveSlot()
    return 0
end

function SaveManager:quickSave()
    return self:save(self:getQuickSaveSlot())
end

function SaveManager:quickLoad()
    return self:load(self:getQuickSaveSlot())
end

return SaveManager