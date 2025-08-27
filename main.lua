local GameManager = require("gamemanager")
local UI = require("ui")
local SlotMachine = require("slotmachine")
local Audio = require("audio")
local Effects = require("effects")
local SaveManager = require("savemanager")

function love.load()
    love.window.setTitle("Lucky Rogue")
    
    math.randomseed(os.time())
    
    GameManager:init()
    UI:init()
    SlotMachine:init()
    Audio:init()
    Effects:init()
    SaveManager:init()
    
    print("Lucky Rogue - Game Started")
    print("Current State: MENU")
end

function love.update(dt)
    GameManager:update(dt)
    UI:update(dt)
    SlotMachine:update(dt)
    Effects:update(dt)
end

function love.draw()
    UI:draw()
    
    if GameManager.currentState == GameManager.States.PLAYING then
        SlotMachine:draw()
        Effects:draw()
        
        love.graphics.setColor(1, 1, 1)
        love.graphics.setFont(love.graphics.newFont(18))
        love.graphics.print("Coins: " .. GameManager.coins, 10, 10)
        love.graphics.print("Floor: " .. GameManager.currentFloor, 10, 35)
        love.graphics.print("Rent Due: " .. GameManager.rentAmount, 10, 60)
        love.graphics.print("Spins Remaining: " .. GameManager.spinsRemaining, 10, 85)
    end
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    elseif key == "f5" then
        SaveManager:quickSave()
    elseif key == "f9" then
        SaveManager:quickLoad()
    elseif key == "space" then
        if GameManager.currentState == GameManager.States.MENU then
            GameManager:changeState(GameManager.States.PLAYING)
        elseif GameManager.currentState == GameManager.States.PLAYING then
            if GameManager.spinsRemaining > 0 and not SlotMachine.isSpinning then
                if SlotMachine:spin() then
                    GameManager.spinsRemaining = GameManager.spinsRemaining - 1
                    Audio:playSpinSound()
                end
            end
        end
    elseif key == "s" and GameManager.currentState == GameManager.States.PLAYING then
        GameManager:changeState(GameManager.States.SHOPPING)
    elseif key == "r" and GameManager.currentState == GameManager.States.PLAYING then
        if GameManager:payRent() then
            GameManager:advanceFloor()
        else
            GameManager:changeState(GameManager.States.GAME_OVER)
        end
    end
end

function love.mousepressed(x, y, button)
    UI:mousepressed(x, y, button)
end