local board = require "board"

function love.load()
    board:start(10, 20)

end

function love.update(dt)
    board:update(dt)

end

function love.draw()
    board:draw()

end

function love.mousepressed(x, y, button)
    if button == 1 then
        board:leftclick(x, y)
    elseif button == 2 then
        board:rightclick(x,y)
    
    end
end