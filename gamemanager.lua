local GameManager = {}

GameManager.States = {
    MENU = "MENU",
    PLAYING = "PLAYING",
    SHOPPING = "SHOPPING",
    GAME_OVER = "GAME_OVER"
}

GameManager.currentState = GameManager.States.MENU
GameManager.currentFloor = 1
GameManager.coins = 0
GameManager.rentAmount = 50
GameManager.spinsRemaining = 10

GameManager.callbacks = {
    onStateChanged = nil,
    onCoinsChanged = nil,
    onFloorChanged = nil
}

function GameManager:init()
    self.currentState = self.States.MENU
    self.currentFloor = 1
    self.coins = 0
    self.rentAmount = 50
    self.spinsRemaining = 10
end

function GameManager:update(dt)
end

function GameManager:changeState(newState)
    self.currentState = newState
    if self.callbacks.onStateChanged then
        self.callbacks.onStateChanged(newState)
    end
    print("State changed to: " .. newState)
end

function GameManager:addCoins(amount)
    self.coins = self.coins + amount
    if self.callbacks.onCoinsChanged then
        self.callbacks.onCoinsChanged(self.coins)
    end
end

function GameManager:payRent()
    if self.coins >= self.rentAmount then
        self.coins = self.coins - self.rentAmount
        if self.callbacks.onCoinsChanged then
            self.callbacks.onCoinsChanged(self.coins)
        end
        return true
    end
    return false
end

function GameManager:advanceFloor()
    self.currentFloor = self.currentFloor + 1
    self.rentAmount = math.floor(self.rentAmount * 1.5)
    self.spinsRemaining = 10 + self.currentFloor
    if self.callbacks.onFloorChanged then
        self.callbacks.onFloorChanged(self.currentFloor)
    end
end


return GameManager