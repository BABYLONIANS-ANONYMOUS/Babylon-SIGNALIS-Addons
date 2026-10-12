local debugging = CreateClientConVar("guiscaler_debug","0",true,false,"Debugging for scripting.",0,1)


local DEBUG_DARK   = Color(30, 30, 30, 255)
local DEBUG_DGRAY  = Color(60, 60, 60, 200)
local DEBUG_GRAY   = Color(100, 100, 100, 200)
local DEBUG_LGRAY  = Color(160, 160, 160, 200)
local DEBUG_LIGHT  = Color(220, 220, 220, 255)

local dockDict = {
    [NODOCK] = "NODOCK",
    [FILL]  = "FILL",
    [LEFT] = "LEFT",
    [RIGHT] = "RIGHT",
    [TOP] = "TOP",
    [BOTTOM] = "BOTTOM"
}

local debugInfoLines = {}

-- Function to add a line of debug info
function AddDebugInfoLine(text)
    table.insert(debugInfoLines, tostring(text))
end

-- Function to clear debug info lines
function ClearDebugInfoLines()
    debugInfoLines = {}
end

hook.Add("PostRenderVGUI", "GUIScaler_DebugOverlay", function()
    if not debugging:GetBool() then return end

    local panel = vgui.GetHoveredPanel()
    if IsValid(panel) then
        ClearDebugInfoLines()
        local class = panel:GetName()
        AddDebugInfoLine("Panel: " .. class .. " | " .. dockDict[panel:GetDock()])
        -- List all parents up the chain
        local parent = panel:GetParent()
        local parentNames = {}
        local parentDocks = {}
        while IsValid(parent) do
            table.insert(parentNames, parent:GetName())
            table.insert(parentDocks,dockDict[parent:GetDock()])
            parent = parent:GetParent()
        end
        if #parentNames > 0 then
            AddDebugInfoLine("Parents:")
            for i, name in ipairs(parentNames) do
                AddDebugInfoLine("  >" .. name .. " | " .. parentDocks[i] )
            end
        else
            AddDebugInfoLine("Parents: (none)")
        end
        -- List all functions in the panel's metatable
        local funcs = {}
        local mt = getmetatable(panel)
        if mt then
            for k, v in pairs(mt) do
                if type(v) == "function" then
                    table.insert(funcs, k)
                end
            end
        end
        table.sort(funcs)

  
        -- Calculate box size
        surface.SetFont("DermaLarge")
        local maxWidth, totalHeight = 0, 0
        for _, line in ipairs(debugInfoLines) do
            local w, h = surface.GetTextSize(line)
            if w > maxWidth then maxWidth = w end
            totalHeight = totalHeight + h
        end
        local padding = 16
        local lineSpacing = 4
        totalHeight = totalHeight + (#debugInfoLines - 1) * lineSpacing

        local mx, my = input.GetCursorPos()
        local posX, posY = mx + 20, my + 20
        local yThing = -totalHeight
   

        if (posY - totalHeight < 0) then
            yThing = 0
        else
            yThing = -totalHeight
        end

        draw.RoundedBox(3, posX, posY + yThing, maxWidth + padding * 2, totalHeight + padding * 2, DEBUG_DGRAY)

        -- Draw each line
        local y = posY + padding
        for _, line in ipairs(debugInfoLines) do
            draw.SimpleText(line, "DermaLarge", posX + padding, y + yThing, DEBUG_LIGHT, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            local _, h = surface.GetTextSize(line)
            y = y + h + lineSpacing
        end
    end
end)
