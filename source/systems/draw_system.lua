local pd<const> = playdate
local gfx<const> = playdate.graphics

function DrawSystem()
    local system = tiny.processingSystem()
    system.filter = tiny.requireAll("text")

    function system:process(e)
        gfx.drawText(e.text, 10, 10)
    end

    return system
end
