local cell = {}

function cell.new()
    local instance = setmetatable({}, cell)
    cell.__index = cell
    return instance
end

function cell:init(x, y, w, h)
    self.x = x
    self.y = y
    self.height = h
    self.width = w
    self.state = true
    self.goal = false
    self.searched = false

end

function cell:update(dt)

end


function cell:draw()


    if self.state and not self.goal then
        love.graphics.setColor(1, 0, 1)
        love.graphics.rectangle("line", self.x, self.y, self.width, self.height)
    elseif self.goal then
        love.graphics.setColor(1, 1, 0)
        love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    else
        love.graphics.setColor(0, 0, 1)
        love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    end

    if self.searched then 
        love.graphics.setColor(0,1,0)
        love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
    end
    love.graphics.setColor(1, 1, 1)
end


function cell:click(x, y)
    return x >= self.x and
       x <= self.x + self.width and
       y >= self.y and
       y <= self.y + self.height
end
function cell:leftclick(x, y)
    if self:click(x, y) then
        self.goal = false
        self.state = not self.state
    end
end

function cell:rightclick(x, y)
    if self:click(x, y) then
        self.goal = not self.goal
        if self.goal then
            self.state = false
        else
            self.state = true
        end
    end
end

function celL:searched()
    self.searched = true
end
return cell