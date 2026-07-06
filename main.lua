local board = require "board"

local row = 10
local col = 10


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

local function bfs(x,y)
    local queue = {{x,y}}
    local dir = {{0,1},{0,-1},{1,0},{-1,0}}
    box[x][y].searched = true
    
    while not foundGoal do
        local xn = queue[1][1]
        local yn = queue[1][2]
        table.remove(queue, 1)
for _, i in ipairs(dir) do
    local next_x = xn + i[1]
    local next_y = yn + i[2]
    
    if next_x >= 1 and next_x <= row and next_y >= 1 and next_y <= col then
        if box[next_x][next_y].state then

            if box[next_x][next_y].goal then
        print("WIN")
         foundGoal = true break end
            if not box[next_x][next_y].searched then
                box[next_x][next_y].searched = true
                table.insert(queue, {next_x, next_y})
            end
        end
    end
    
    
    coroutine.yield()
end end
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
            print("Coroutine error: " .. tostring(err))
            co = nil
         elseif coroutine.status(co) == "dead" then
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
            bfs(5, 5)
        end)
    end
end


