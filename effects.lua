local Effects = {}

Effects.particles = {}
Effects.animations = {}

function Effects:init()
    self.particles = {}
    self.animations = {}
end

function Effects:update(dt)
    for i = #self.particles, 1, -1 do
        local particle = self.particles[i]
        particle:update(dt)
        
        if particle.dead then
            table.remove(self.particles, i)
        end
    end
    
    for i = #self.animations, 1, -1 do
        local anim = self.animations[i]
        anim:update(dt)
        
        if anim.finished then
            table.remove(self.animations, i)
        end
    end
end

function Effects:draw()
    for _, particle in ipairs(self.particles) do
        particle:draw()
    end
    
    for _, anim in ipairs(self.animations) do
        anim:draw()
    end
end

function Effects:createCoinBurst(x, y, amount)
    local count = math.min(amount, 20)
    for i = 1, count do
        local angle = (i / count) * math.pi * 2
        local speed = 100 + math.random() * 200
        
        local particle = {
            x = x,
            y = y,
            vx = math.cos(angle) * speed,
            vy = math.sin(angle) * speed - 150,
            life = 1.0,
            maxLife = 1.0,
            size = 8 + math.random() * 4,
            color = {1, 0.9, 0.2, 1},
            dead = false
        }
        
        function particle:update(dt)
            self.x = self.x + self.vx * dt
            self.y = self.y + self.vy * dt
            self.vy = self.vy + 400 * dt
            self.vx = self.vx * (1 - dt * 2)
            
            self.life = self.life - dt
            if self.life <= 0 then
                self.dead = true
            end
            
            self.color[4] = self.life / self.maxLife
        end
        
        function particle:draw()
            love.graphics.setColor(self.color)
            love.graphics.circle("fill", self.x, self.y, self.size * (self.life / self.maxLife))
        end
        
        table.insert(self.particles, particle)
    end
end

function Effects:createSparkle(x, y, color)
    local particle = {
        x = x,
        y = y,
        rotation = 0,
        scale = 0,
        targetScale = 1,
        life = 0.5,
        maxLife = 0.5,
        color = color or {1, 1, 0, 1},
        dead = false
    }
    
    function particle:update(dt)
        self.rotation = self.rotation + dt * 5
        
        if self.scale < self.targetScale then
            self.scale = math.min(self.targetScale, self.scale + dt * 4)
        end
        
        self.life = self.life - dt
        if self.life <= 0 then
            self.dead = true
        end
        
        self.color[4] = self.life / self.maxLife
    end
    
    function particle:draw()
        love.graphics.push()
        love.graphics.translate(self.x, self.y)
        love.graphics.rotate(self.rotation)
        love.graphics.scale(self.scale, self.scale)
        
        love.graphics.setColor(self.color)
        local size = 20
        love.graphics.push()
        for i = 1, 4 do
            love.graphics.rotate(math.pi / 2)
            love.graphics.polygon("fill", 0, 0, -size/4, -size, 0, -size/2, size/4, -size)
        end
        love.graphics.pop()
        
        love.graphics.pop()
    end
    
    table.insert(self.particles, particle)
end

function Effects:createWinAnimation(x, y, text, color)
    local anim = {
        x = x,
        y = y,
        text = text,
        scale = 0,
        targetScale = 1.5,
        bounce = 0,
        time = 0,
        duration = 2,
        color = color or {1, 1, 0, 1},
        finished = false
    }
    
    function anim:update(dt)
        self.time = self.time + dt
        
        if self.scale < self.targetScale then
            self.scale = self.scale + dt * 8
            if self.scale > self.targetScale then
                self.scale = self.targetScale
                self.bounce = 0.2
            end
        end
        
        if self.bounce > 0 then
            self.bounce = self.bounce - dt * 2
            self.scale = self.targetScale + math.sin(self.bounce * 10) * 0.1
        end
        
        self.y = self.y - dt * 30
        
        if self.time >= self.duration then
            self.finished = true
        end
        
        self.color[4] = math.max(0, 1 - (self.time / self.duration))
    end
    
    function anim:draw()
        love.graphics.push()
        love.graphics.translate(self.x, self.y)
        love.graphics.scale(self.scale, self.scale)
        
        love.graphics.setColor(self.color)
        love.graphics.setFont(love.graphics.newFont(24))
        love.graphics.printf(self.text, -100, 0, 200, "center")
        
        love.graphics.pop()
    end
    
    table.insert(self.animations, anim)
end

function Effects:createShakeAnimation(intensity, duration)
    local shake = {
        intensity = intensity or 5,
        duration = duration or 0.3,
        time = 0,
        offsetX = 0,
        offsetY = 0,
        finished = false
    }
    
    function shake:update(dt)
        self.time = self.time + dt
        
        if self.time < self.duration then
            local factor = 1 - (self.time / self.duration)
            self.offsetX = (math.random() * 2 - 1) * self.intensity * factor
            self.offsetY = (math.random() * 2 - 1) * self.intensity * factor
        else
            self.offsetX = 0
            self.offsetY = 0
            self.finished = true
        end
    end
    
    function shake:draw()
        love.graphics.translate(self.offsetX, self.offsetY)
    end
    
    table.insert(self.animations, shake)
    return shake
end

function Effects:createPulseEffect(x, y, radius, color)
    local pulse = {
        x = x,
        y = y,
        radius = 0,
        maxRadius = radius or 50,
        lineWidth = 3,
        color = color or {1, 1, 1, 1},
        life = 1,
        maxLife = 1,
        dead = false
    }
    
    function pulse:update(dt)
        self.radius = self.radius + dt * 100
        self.life = self.life - dt
        
        if self.life <= 0 or self.radius > self.maxRadius then
            self.dead = true
        end
        
        self.color[4] = self.life / self.maxLife
    end
    
    function pulse:draw()
        love.graphics.setColor(self.color)
        love.graphics.setLineWidth(self.lineWidth)
        love.graphics.circle("line", self.x, self.y, self.radius)
    end
    
    table.insert(self.particles, pulse)
end

return Effects