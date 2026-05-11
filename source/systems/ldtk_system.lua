local pd<const> = playdate
local gfx<const> = playdate.graphics

function LDtkSystem()
    local system = tiny.processingSystem()
    system.filter = tiny.requireAll("levelTilemap")

    function system:process(e)
        e.levelTilemap:draw(0, 0)
    end

    return system
end
