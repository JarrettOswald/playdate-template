import "../libs/tiny"
import "../libs/bump"
import "../libs/LDtk"

import "/systems/print_system"
import "/systems/draw_system"
import "/systems/ldtk_system"

local pd<const> = playdate
local gfx<const> = playdate.graphics

local tinyWorld = tiny.world()
local bumpWorld = bump.newWorld(1)

local print = {
    text = "Hello Playdate!"
}

local ldtk = {
    ldtk = LDtk.load("/ldtk/world.ldtk"),
    levelTilemap = LDtk.create_tilemap("Level_0")
}

tinyWorld:addEntity(print)
tinyWorld:addEntity(ldtk)

tinyWorld:addSystem(PrintSystem())
tinyWorld:addSystem(LDtkSystem())
tinyWorld:addSystem(DrawSystem())

function pd.update()
    playdate.graphics.clear()

    tinyWorld:update(1)

    playdate.drawFPS(0, 0)
end
