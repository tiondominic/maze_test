local board = {}
local cell = require "cell"

function board:start(rows, cols)
    local w, h = love.graphics.getDimensions()

    self.cells = {}

    local cellWidth = w / cols
    local cellHeight = h / rows

    for i = 1, rows do
        self.cells[i] = {}

        for j = 1, cols do
            local a = cell.new()

            local x = (j - 1) * cellWidth
            local y = (i - 1) * cellHeight

            a:init(x, y, cellWidth, cellHeight)
            self.cells[i][j] = a
        end
    end

    print(self.cells[1][2].state)
end

function board:update(dt)
    for _, i in ipairs(self.cells) do
        for _, j in ipairs(i) do
            j:update(dt)
        end
    end
end

function board:draw()
    for _, i in ipairs(self.cells) do
        for _, j in ipairs(i) do
            j:draw()
        end
    end
end

function board:leftclick(x, y)
    for _, row in ipairs(self.cells) do
        for _, cell in ipairs(row) do
            cell:leftclick(x, y)
        end
    end
end

function board:rightclick(x, y)
    local clickedAny = false

    for _, row in ipairs(self.cells) do
        for _, cell in ipairs(row) do
            if cell:click(x, y) then
                cell.goal = true
                cell.state = true
                clickedAny = true
            else
                cell.goal = false
            end
        end
    end
end

return board
