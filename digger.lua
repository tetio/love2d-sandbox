local digger = {}

function init(x, y, dx, dy, width, height)
    digger.x = x
    digger.y = y
    digger.dx = dx
    digger.dy = dy
    digger.width = width
    digger.height = height
end

function move()
    local shiftX = ((math.random() * 3) % 3) - 1
    local shiftY = ((math.random() * 3) % 3) - 1
    digger.x = digger.x + digger.dx + shiftX
    digger.y = digger.y + digger.dy + shiftY
    if digger.x < 1 then
        digger.x = 1
        digger.dx = digger.dx * -1
    end
    if digger.y < 1 then
        digger.y = 1
        digger.dy = digger.dy * -1
    end
    if digger.x > digger.width - 2 then
        digger.x = digger.width - 1
        digger.dx = digger.dx * -1
    end
    if digger.y > digger.height - 2 then
        digger.y = digger.height - 1
        digger.dy = digger.dy * -1
    end
end

local function isValidPosition(x, y)
    return (x > 1 and y > 1 and x < width - 2 and y < height - 2)
end


function dig()
    holes = {}
    depth = ((math.random() * 2) % 2) + 1
    if depth >= 1 then
        if (isValidPosition(digger.x, digger.y)) then
            table.insert(holes, { digger.x, digger.y })
        end
    end
    if depth == 2 then
        if (isValidPosition(digger.x + 1, digger.y)) then
            table.insert(holes, { digger.x + 1, digger.y })
        end
        if (isValidPosition(digger.x - 1, digger.y)) then
            table.insert(holes, { digger.x - 1, digger.y })
        end
    end
    return holes
end

return digger
