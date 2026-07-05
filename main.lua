local board = require "board"

local row = 18
local col = 40


function love.load()
    board:start(row, col)
    box = board.cells
end

local foundGoal = false
local function dfs(x, y)
    if foundGoal then return end

    if x > row or x <= 0 then return end
    if y > col or y <= 0 then return end
    if not box[x][y].state then return end
    if box[x][y].searched then return end

    if box[x][y].goal then
        print("WIN")
        foundGoal = true
        return
    end

    box[x][y].searched = true

    coroutine.yield()

    dfs(x, y + 1)
    dfs(x, y - 1)
    dfs(x + 1, y)
    dfs(x - 1, y)
end

local co
local timer = 0
local delay = 0.1
function love.update(dt)
    board:update(dt)

    if co then
        timer = timer + dt

        if timer >= delay then
            timer = 0
            local status, err = coroutine.resume(co)

            if not status then
                print(err)
                co = nil
            end

            if coroutine.status(co) == "dead" then
                co = nil
            end
        end
    end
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

function love.keypressed(key)
    if key == "space" then
        print("dfs started")
        co = coroutine.create(function()
            dfs(1, 1)
        end)
    end
end


