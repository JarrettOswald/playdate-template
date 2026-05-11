local pd<const> = playdate
local gfx<const> = playdate.graphics

function DrawSystem()
    local system = tiny.processingSystem()
    system.filter = tiny.requireAll("text")

    function system:preProcess(dt)
        gfx.setFont(gfx.getSystemFont(gfx.font.kVariantBold))
    end

    function system:postProcess(dt)
        gfx.setFont(gfx.getSystemFont(gfx.font.kVariantNormal))
    end

    function system:process(e)
        local textWidth = gfx.getTextSize(e.text)
        local x = pd.display.getWidth() / 2 - textWidth / 2
        local y = pd.display.getHeight() / 2

        gfx.drawText(e.text, x, y)
    end

    return system
end
