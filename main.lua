local Player = require('player')

local player

function love.load()
    love.window.setTitle('Love2D Learning')

    player = Player.new(40, 40, 100)
end

function love.update(dt)
    player:update(dt)
end

function love.draw()
    player:draw()
end

function love.mousepressed(x, y, button, istouch)
    player:mousepressed(x, y, button, istouch)
end

function love.mousereleased(x, y, button, istouch)
    player:mousereleased(x, y, button, istouch)
end
