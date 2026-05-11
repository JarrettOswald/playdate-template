import "../libs/tiny"
import "../libs/bump"

import "/systems/print_system"
import "/systems/draw_system"

local pd<const> = playdate
local gfx<const> = playdate.graphics

local tinyWorld = tiny.world()
local bumpWorld = bump.newWorld(1)

local print = {
    text = "hello world"
}

tinyWorld:addEntity(print)

tinyWorld:addSystem(PrintSystem())
tinyWorld:addSystem(DrawSystem())


function pd.update()
    playdate.graphics.clear()

    tinyWorld:update(1)

    playdate.drawFPS(0, 0)
end
