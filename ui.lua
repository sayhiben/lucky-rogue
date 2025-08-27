local GameManager = require("gamemanager")

local UI = {}

UI.buttons = {}
UI.fonts = {}

function UI:init()
    self.fonts.title = love.graphics.newFont(48)
    self.fonts.large = love.graphics.newFont(32)
    self.fonts.normal = love.graphics.newFont(24)
    self.fonts.small = love.graphics.newFont(16)
    
    self:createButtons()
end

function UI:createButtons()
    self.buttons = {}
    
    table.insert(self.buttons, {
        id = "start",
        x = love.graphics.getWidth()/2 - 100,
        y = love.graphics.getHeight()/2,
        width = 200,
        height = 50,
        text = "Start Game",
        visible = function() return GameManager.currentState == GameManager.States.MENU end,
        action = function()
            GameManager:changeState(GameManager.States.PLAYING)
        end
    })
    
    table.insert(self.buttons, {
        id = "spin",
        x = love.graphics.getWidth()/2 - 100,
        y = love.graphics.getHeight()/2,
        width = 200,
        height = 50,
        text = "SPIN",
        visible = function() 
            return GameManager.currentState == GameManager.States.PLAYING and 
                   GameManager.spinsRemaining > 0 
        end,
        action = function()
            GameManager:spin()
        end
    })
    
    table.insert(self.buttons, {
        id = "shop",
        x = love.graphics.getWidth()/2 - 250,
        y = love.graphics.getHeight()/2 + 100,
        width = 200,
        height = 50,
        text = "Shop",
        visible = function() return GameManager.currentState == GameManager.States.PLAYING end,
        action = function()
            GameManager:changeState(GameManager.States.SHOPPING)
        end
    })
    
    table.insert(self.buttons, {
        id = "payrent",
        x = love.graphics.getWidth()/2 + 50,
        y = love.graphics.getHeight()/2 + 100,
        width = 200,
        height = 50,
        text = "Pay Rent",
        visible = function() 
            return GameManager.currentState == GameManager.States.PLAYING and 
                   GameManager.spinsRemaining == 0 
        end,
        action = function()
            if GameManager:payRent() then
                GameManager:advanceFloor()
            else
                GameManager:changeState(GameManager.States.GAME_OVER)
            end
        end
    })
    
    table.insert(self.buttons, {
        id = "back",
        x = 50,
        y = love.graphics.getHeight() - 100,
        width = 150,
        height = 40,
        text = "Back",
        visible = function() return GameManager.currentState == GameManager.States.SHOPPING end,
        action = function()
            GameManager:changeState(GameManager.States.PLAYING)
        end
    })
    
    table.insert(self.buttons, {
        id = "restart",
        x = love.graphics.getWidth()/2 - 100,
        y = love.graphics.getHeight()/2 + 100,
        width = 200,
        height = 50,
        text = "Restart",
        visible = function() return GameManager.currentState == GameManager.States.GAME_OVER end,
        action = function()
            GameManager:init()
            GameManager:changeState(GameManager.States.MENU)
        end
    })
end

function UI:update(dt)
    local width = love.graphics.getWidth()
    local height = love.graphics.getHeight()
    
    self.buttons[1].x = width/2 - 100
    self.buttons[1].y = height/2
    
    self.buttons[2].x = width/2 - 100
    self.buttons[2].y = height/2
    
    self.buttons[3].x = width/2 - 250
    self.buttons[3].y = height/2 + 100
    
    self.buttons[4].x = width/2 + 50
    self.buttons[4].y = height/2 + 100
    
    self.buttons[5].y = height - 100
    
    self.buttons[6].x = width/2 - 100
    self.buttons[6].y = height/2 + 100
end

function UI:draw()
    local width = love.graphics.getWidth()
    local height = love.graphics.getHeight()
    
    love.graphics.setColor(1, 1, 1)
    
    if GameManager.currentState == GameManager.States.MENU then
        love.graphics.setFont(self.fonts.title)
        love.graphics.printf("Lucky Rogue", 0, height/4, width, "center")
        
        love.graphics.setFont(self.fonts.small)
        love.graphics.printf("A roguelike slot machine game", 0, height/4 + 60, width, "center")
        love.graphics.printf("Press SPACE to start", 0, height/4 + 90, width, "center")
        
    elseif GameManager.currentState == GameManager.States.PLAYING then
        love.graphics.setFont(self.fonts.large)
        love.graphics.printf("Floor " .. GameManager.currentFloor, 0, 50, width, "center")
        
        love.graphics.setFont(self.fonts.normal)
        local slotY = height/2 - 150
        love.graphics.rectangle("line", width/2 - 300, slotY, 600, 100)
        
        love.graphics.setFont(self.fonts.small)
        love.graphics.printf("Press SPACE to spin | S for shop | R to pay rent", 
                            0, height - 30, width, "center")
        
    elseif GameManager.currentState == GameManager.States.SHOPPING then
        love.graphics.setFont(self.fonts.large)
        love.graphics.printf("SHOP", 0, 50, width, "center")
        
        love.graphics.setFont(self.fonts.normal)
        love.graphics.printf("Shop coming soon!", 0, height/2, width, "center")
        
    elseif GameManager.currentState == GameManager.States.GAME_OVER then
        love.graphics.setFont(self.fonts.title)
        love.graphics.setColor(1, 0.2, 0.2)
        love.graphics.printf("GAME OVER", 0, height/3, width, "center")
        
        love.graphics.setColor(1, 1, 1)
        love.graphics.setFont(self.fonts.normal)
        love.graphics.printf("You reached floor " .. GameManager.currentFloor, 
                            0, height/2 - 50, width, "center")
        love.graphics.printf("Final coins: " .. GameManager.coins, 
                            0, height/2 - 20, width, "center")
    end
    
    for _, button in ipairs(self.buttons) do
        if button.visible() then
            self:drawButton(button)
        end
    end
end

function UI:drawButton(button)
    love.graphics.setColor(0.3, 0.3, 0.3)
    love.graphics.rectangle("fill", button.x, button.y, button.width, button.height, 5)
    
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("line", button.x, button.y, button.width, button.height, 5)
    
    love.graphics.setFont(self.fonts.normal)
    love.graphics.printf(button.text, button.x, button.y + button.height/2 - 12, 
                         button.width, "center")
end

function UI:mousepressed(x, y, mouseButton)
    if mouseButton == 1 then
        for _, button in ipairs(self.buttons) do
            if button.visible() and 
               x >= button.x and x <= button.x + button.width and
               y >= button.y and y <= button.y + button.height then
                button.action()
                break
            end
        end
    end
end

return UI