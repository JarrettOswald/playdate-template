local pd<const> = playdate
local gfx<const> = playdate.graphics

function PrintSystem()
    local system = tiny.processingSystem()
    system.filter = tiny.requireAll("text")

    function system:process(e)
        print(e.text)
    end

    return system
end
