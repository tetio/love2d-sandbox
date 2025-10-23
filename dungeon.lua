
local dungeon = {}

digger = require 'digger'

width, height = 256, 256

function dungeon.init()
    for x = 0, width-1 do
        for y = 0, height-1 do
            dungeon[y*height + x] = "W"
        end
    end

    tunnel = {}
    --digger

end


function dungeon.get(x, y)
    return dungeon[y*height + x]
end

return dungeon