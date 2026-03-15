local Player = {}
Player.__index = Player

function Player.new(x, y, speed)
    local self = setmetatable({}, Player)

    self.x = x
    self.y = y
    self.speed = speed
    self.radius = 40
    self.isdragged = false

    return self
end

function Player:update(dt)
    if love.keyboard.isDown('w') then
        self.y = self.y - self.speed * dt
    end

    if love.keyboard.isDown('s') then
        self.y = self.y + self.speed * dt
    end

    if love.keyboard.isDown('a') then
        self.x = self.x - self.speed * dt
    end

    if love.keyboard.isDown('d') then
        self.x = self.x + self.speed * dt
    end

    if self.isdragged == true then
        self.x = love.mouse.getX()
        self.y = love.mouse.getY()
    end
end

function Player:draw()
    love.graphics.circle('fill', self.x, self.y, self.radius)
end

function Player:mousepressed(x, y, button, istouch)
    if button == 1 then
        if x >= self.x - self.radius and x <= self.x + self.radius then
            if y >= self.y - self.radius and y <= self.y + self.radius then
                self.isdragged = true
            end
        end
    end
end

function Player:mousereleased(x, y, button, istouch)
    if button == 1 then
        self.isdragged = false
    end
end

return Player
