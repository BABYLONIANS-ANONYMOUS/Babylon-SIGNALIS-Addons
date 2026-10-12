// Created by Wontairr
local clientMult =          CreateClientConVar("guiscaler_scale_multiplier","1",true,true,"Multiplier for the size of vgui elements.",0.01,20)
local onlySpawnmenu =       CreateClientConVar("guiscaler_only_spawnmenu","1",true,true,"If set to 1, the gui scaling will only affect the spawnmenu. If set to 2, the context menu and spawnmenu will be affected.",0,2)
local tabHeightMult =       CreateClientConVar("guiscaler_tab_height_multiplier","1",true,true,"Multiplier for the height of tabs.",0.1,10)
local spawnMenuTopMargin =  CreateClientConVar("guiscaler_top_margin_multiplier","1",true,true,"Multiplier for the top margin of the spawnmenu",0.1,10)
local fontWeightMult =      CreateClientConVar("guiscaler_font_boldness_multiplier","1",true,true,"Multiplier for the font boldness",0.1,10)
local fontScaleMult =       CreateClientConVar("guiscaler_font_scale_multiplier","1",true,true,"Multiplier for the font scale",0.1,2)
local scaleTrees =          CreateClientConVar("guiscaler_scale_tree_nodes","1",true,true,"Scale Trees (Things like the prop categories on the left of the spawnmenu) will be scaled. 0 - No Scaling, 1 - Scaling, 2 - Everything but Tool Menu",0,2)
local scaleSpawnIcons =     CreateClientConVar("guiscaler_scale_spawnicons","0",true,true,"!!!WARNING!!! VERY DANGEROUS. If set to 1, all spawn icons will be resized, this consequentially also means they will be *RE-RENDERED*, all of them.",0,1)


local contextBarMult =      CreateClientConVar("guiscaler_contextbar_height_multiplier","1",true,true,"Multiplier for the context bar height (bar at the top when in context or spawnmenu)",0.1,10)

local contextBar = nil

local mult = math.Clamp((ScrH() / 1080) * clientMult:GetFloat(),0.1,20)

-- See if a panel is a descendant of another panel.
local function IsDescendantOf(child, possibleParent)
    local current = child:GetParent()
    while IsValid(current) do
        if current == possibleParent then
            return true
        end
        current = current:GetParent()
    end
    return false
end


local function getScaleTrees(panel)
    local scaleMode = scaleTrees:GetInt()
    if scaleMode == 0 then return true end
    if scaleMode == 1 then return false end

    if scaleMode == 2 then  

        local top = vgui.GetWorldPanel()
        local toolmenu = top:Find("ToolPanel")

        if IsValid(toolmenu) then
            return IsDescendantOf(panel,toolmenu)
        end

        return false
    end

    return false
end

local function getScaleSpawnIcon(panel)
    return !scaleSpawnIcons:GetBool()
end

local blackList = {
    CSpawnIcon = getScaleSpawnIcon,
    ModelImage = getScaleSpawnIcon,
    SpawnIcon = getScaleSpawnIcon,
    DTree = getScaleTrees,
    DTree_Node = getScaleTrees,
    DTree_Node_Button = getScaleTrees,

}
local fonts = {
    DermaDefault = "GUIScaler_BigFont",
    DermaDefaultBold = "GUIScaler_BigFontBold",
    DermaLarge = "GUIScaler_BigFontLarge",
}

local nextUpdate = -1
local nextVGUICheck = 0


local function CreateFont()
    if system.IsLinux() then
        surface.CreateFont("GUIScaler_BigFont", {
            font = "DejaVu Sans",
            size = 14 * mult * fontScaleMult:GetFloat(),
            weight = 600 * fontWeightMult:GetFloat(),
            antialias = true,
            extended = true
        })
        surface.CreateFont("GUIScaler_BigFontBold", {
            font = "DejaVu Sans",
            size = 14 * mult * fontScaleMult:GetFloat(),
            weight = 800 * fontWeightMult:GetFloat(),
            antialias = true,
            extended = true
        })
    else
        surface.CreateFont("GUIScaler_BigFont", {
            font = "Tahoma",
            size = 13 * mult * fontScaleMult:GetFloat(),
            weight = 600 * fontWeightMult:GetFloat(),
            antialias = true,
            extended = true
        })
        surface.CreateFont("GUIScaler_BigFontBold", {
            font = "Tahoma",
            size = 13 * mult * fontScaleMult:GetFloat(),
            weight = 800 * fontWeightMult:GetFloat(),
            antialias = true,
            extended = true
        })
    end
    surface.CreateFont("GUIScaler_BigFontLarge", {
        font = "Roboto",
        size = 32 * mult,
        weight = 500,
        antialias = true,
        extended = true
    })
    surface.CreateFont("GUIScaler_BigFontContentHeader", {
        font = "Helvetica",
        size = 50 * mult,
        weight = 1000,
        antialias = true,
        extended = true
    })

    
end

CreateFont()


local lastVguiCount = #vgui.GetAll()

local spawnmenuOpen = false

cvars.AddChangeCallback("guiscaler_scale_multiplier",function()
    mult = math.Clamp((ScrH() / 1080) * clientMult:GetFloat(),0.1,20)
    if !gui.IsConsoleVisible() then return end
    GUIScaler_Update(true)
    CreateFont()
    
end,"guiscaler_scale_update_callback")

cvars.AddChangeCallback("guiscaler_only_spawnmenu",function()
    if !gui.IsConsoleVisible() then return end
    GUIScaler_Update(true,true)
    lastVguiCount = 0
end,"guiscaler_spawnmenu_update_callback")

cvars.AddChangeCallback("guiscaler_font_boldness_multiplier",function()
    CreateFont()
end,"guiscaler_font_bold_callback")
cvars.AddChangeCallback("guiscaler_font_scale_multiplier",function()
    CreateFont()
end,"guiscaler_font_scale_callback")

local ogContentIconPaint = nil 

local matOverlay_Normal = Material( "gui/ContentIcon-normal.png" )
local matOverlay_Hovered = Material( "gui/ContentIcon-hovered.png" )

local matOverlay_AdminOnly = Material( "icon16/shield.png" )
local matOverlay_NPCWeapon = Material( "icon16/monkey.png" )
local matOverlay_NPCWeaponSelected = Material( "icon16/monkey_tick.png" )

local shadowColor = Color( 0, 0, 0, 200 )
local function DrawTextShadow( text, x, y )
	draw.SimpleText( text, "GUIScaler_BigFont", x + 1, y + 1, shadowColor )
	draw.SimpleText( text, "GUIScaler_BigFont", x, y, color_white )
end
local newContentIconPaint = function(self,w,h)

    if ( self.Depressed && !self.Dragging ) then
    	if ( self.Border != 8 ) then
    		self.Border = 8
    		self:OnDepressionChanged( true )
    	end
    else
    	if ( self.Border != 0 ) then
    		self.Border = 0
    		self:OnDepressionChanged( false )
    	end
    end

    render.PushFilterMag( TEXFILTER.ANISOTROPIC )
    render.PushFilterMin( TEXFILTER.ANISOTROPIC )

    self.Image:PaintAt( 3 + self.Border, 3 + self.Border, 128 - 8 - self.Border * 2, 128 - 8 - self.Border * 2 )

    render.PopFilterMin()
    render.PopFilterMag()

    surface.SetDrawColor( 255, 255, 255, 255 )

    local drawText = false
    if ( !dragndrop.IsDragging() && ( self:IsHovered() || self.Depressed || self:IsChildHovered() ) ) then

    	surface.SetMaterial( matOverlay_Hovered )

    else

    	surface.SetMaterial( matOverlay_Normal )
    	drawText = true

    end

    surface.DrawTexturedRect( self.Border, self.Border, w - self.Border * 2, h - self.Border * 2 )

    -- Admin only icon
    if ( self:GetAdminOnly() ) then
    	surface.SetMaterial( matOverlay_AdminOnly )
    	surface.DrawTexturedRect( self.Border + 8, self.Border + 8, 16, 16 )
    end

    -- Draw NPC weapon support icon
    -- This whole thing could be more dynamic
    if ( self:GetIsNPCWeapon() ) then
    	surface.SetMaterial( matOverlay_NPCWeapon )

    	if ( self:GetSpawnName() == GetConVarString( "gmod_npcweapon" ) ) then
    		surface.SetMaterial( matOverlay_NPCWeaponSelected )
    	end

    	surface.DrawTexturedRect( w - self.Border - 24, self.Border + 8, 16, 16 )
    end

    self:ScanForNPCWeapons()

    if ( drawText ) then
    	local buffere = self.Border + 10

    	-- Set up smaller clipping so cut text looks nicer
    	local px, py = self:LocalToScreen( buffere, 0 )
    	local pw, ph = self:LocalToScreen( w - buffere, h )
    	render.SetScissorRect( px, py, pw, ph, true )

    	-- Calculate X pos
    	surface.SetFont( "GUIScaler_BigFont" )
    	local tW, tH = surface.GetTextSize( self.m_NiceName )

    	local x = w / 2 - tW / 2
    	if ( tW > ( w - buffere * 2 ) ) then
    		local mx, my = self:ScreenToLocal( input.GetCursorPos() )
    		local diff = tW - w + buffere * 2

    		x = buffere + math.Remap( math.Clamp( mx, 0, w ), 0, w, 0, -diff )
    	end

    	-- Draw
    	DrawTextShadow( self.m_NiceName, x, h - tH - 9 )

    	render.SetScissorRect( 0, 0, 0, 0, false )
    end
end



local PanelPaintAt = nil

local newPaintAt = function(self,x,y,dw,dh)
    x = x * mult
    y = y * mult
    dw = dw * mult
    dh = dh * mult

    PanelPaintAt(self,x,y,dw,dh)

end

local ogGetTabHeight = nil

local function newGetTabHeight(self)

	if ( self:IsActive() ) then
		return 20 * mult * tabHeightMult:GetFloat()
	else
		return 19 * mult
	end

end

-- Same as above but for resetting
local panelConditionalResetFunctions = {
    DTab = function(panel)
        panel:GetPropertySheet():SizeToContentWidth()
        if ogGetTabHeight != nil and ogGetTabHeight != panel.GetTabHeight then
            panel.GetTabHeight = ogGetTabHeight
        end
    end,
    PostProcessIcon = function(panel)
        if PanelPaintAt != nil and PanelPaintAt != panel.Image.PaintAt then
            panel.Image.PaintAt = PanelPaintAt
        end
        if panel.checkbox then
            panel.checkbox:SetPos( panel:GetWide() - 20 - 8, 8 )
        end
    end,
    ContentIcon = function(panel)
        if PanelPaintAt != nil and PanelPaintAt != panel.Image.PaintAt then
            panel.Image.PaintAt = PanelPaintAt
        end
        if ogContentIconPaint != nil and ogContentIconPaint != panel.Paint then
            panel.Paint = ogContentIconPaint
        end
    end,
    DTextEntry = function(panel)
        for ogFont,newFont in pairs(fonts) do
       
            if panel:GetFont() == newFont then
                if panel.SetFont then
                    panel:SetFont(ogFont)
                end
                
                panel:SetFontInternal(ogFont)
                
            end
            
        end
    end,
    DMenuBar = function(panel)
        if not panel:GetParent():GetName() == "SpawnMenu" then return end
        panel:Dock(TOP)
        panel:DockMargin(0,0,0,0)
    end
}
-- Functions to run on specific panel types
local panelConditionalFunctions = {
    DTab = function(panel)
        panel:GetPropertySheet():SizeToContentWidth()
        if ogGetTabHeight == nil then
            ogGetTabHeight = panel.GetTabHeight
        end
        panel.GetTabHeight = newGetTabHeight
    end,
    PostProcessIcon = function(panel)
        if PanelPaintAt == nil then
            PanelPaintAt = panel.Image.PaintAt
        end
        panel.Image.PaintAt = newPaintAt
        if panel.checkbox then
            panel.checkbox:SetPos( panel:GetWide() - 28 * mult, 8 * mult )
        end
    end,
    ContentIcon = function(panel)
        if PanelPaintAt == nil then
            PanelPaintAt = panel.Image.PaintAt
        end
        if ogContentIconPaint == nil then
            ogContentIconPaint = panel.Paint
        end
        panel.Image.PaintAt = newPaintAt
        panel.Paint = newContentIconPaint
    end,
    DHorizontalDivider = function(panel)
        if not panel:GetParent():GetName() == "SpawnMenu" then return end
        local holdpos = panel:GetHoldPos()
        panel:Dock(FILL)

        local l,t,r,b = panel:GetDockMargin()
        panel:DockMargin(l,10 * mult * spawnMenuTopMargin:GetFloat(),r,b)

        panel:SetHoldPos((holdpos or 0) * mult)
    end,
    DTextEntry = function(panel)
        if fonts[panel:GetFont()] then
            panel:SetFont(fonts[panel:GetFont()])
            panel:SetFontInternal(fonts[panel:GetFont()])
        end
    end,
    ContentHeader = function(panel)
        if fonts[panel:GetFont()] then
            panel:SetFont(fonts[panel:GetFont()])
            panel:SetFontInternal(fonts[panel:GetFont()])
        end
    end,
    DMenuBar = function(panel)
        if not panel:GetParent():GetName() == "SpawnMenu" then return end
        panel:Dock(FILL)
        panel:DockMargin(0,0,0,(ScrH()) - (25 * mult * contextBarMult:GetFloat()))
        contextBar = panel
    end,
    DButton = function(panel)
        local w,h = panel:GetSize()
        if not panel.gow then
            panel.gow = w
            panel.goh = h
        end
        panel:SetSize(panel.gow * mult,panel.goh * mult)
    end,
    SpawnIcon = function(panel)
        panel:SetWide(panel:GetWide())
        panel:SetTall(panel:GetTall())
    end,
    DTileLayout = function(panel)
        if not panel.gScFL and scaleSpawnIcons:GetBool() then            
            panel:SetSpaceX(-32)
            panel:SetSpaceY(-32)
        end
        panel:Layout()
    end
}

local maxRecurse = 20000
local recurseCount = 0

local function GUIScaler_ProcessPanel(panel,force,reset)
    if not IsValid(panel) then return end

    if panel.gScF and (force == false or force == nil) then return end
    if !(reset == nil or reset == false) then -- RESET TO OG VALUES
        
        for ogFont,newFont in pairs(fonts) do
       
            if panel:GetFont() == newFont then
                if panel.SetFont then
                    panel:SetFont(ogFont)
                end
                
                panel:SetFontInternal(ogFont)
                
            end

        end
        if reset == "onlyFont" then return end
        if panel.SetLineHeight and panel.golh then
            panel:SetLineHeight(panel.golh)
        end
        if panel.gow then
            panel:SetSize(panel.gow,panel.goh)
        end

        if panelConditionalResetFunctions[panel:GetName()] then
            panelConditionalResetFunctions[panel:GetName()](panel)
        end

        panel.gScF = nil
        panel.gScFL = nil

        panel:InvalidateLayout()

        return
    end
    
    local blacklisted = blackList[panel:GetName()]
    if isfunction(blacklisted) then blacklisted = blacklisted(panel) else blacklisted = blacklisted == true end
    if blacklisted then return end
    local panelFont = panel:GetFont()
    if panelFont and fonts[panelFont] ~= nil then
        if panel.SetFont then
            panel:SetFont(fonts[panelFont])
        end
        panel:SetFontInternal(fonts[panelFont])
    end

    if force == "onlyFont" then return end
    
    local w,h = panel:GetSize()
    if not panel.gow then
        panel.gow = w
        panel.goh = h
    end
    panel:SetSize(panel.gow * mult,panel.goh * mult)

    if panel.SetLineHeight then
        if (panel.GetParentNode and !IsValid(panel:GetParentNode())) or (panel.Expander and !IsValid(panel.Expander)) then
            -- hack because im dumb
        else
            if not panel.golh then panel.golh = panel:GetLineHeight() or 17 end
            
            panel:SetLineHeight(panel.golh * mult)
        end
    end
    

    if panelConditionalFunctions[panel:GetName()] then
        panelConditionalFunctions[panel:GetName()](panel)
    end

    if force then
        panel.gScF = nil
        panel.gScFL = nil
        lastVguiCount = 0
    else
        if panel:GetName() != "DTileLayout" then 
            panel.gScF = true
        else
            panel.gScF = nil
            panel.gScFL = true
        end
    end
    panel:InvalidateLayout()
end

local function GUIScaler_RecursiveProcess(panel,force,reset)
    if not IsValid(panel) then return end
    recurseCount = recurseCount + 1
    if recurseCount > maxRecurse then
        return
    end

    GUIScaler_ProcessPanel(panel,force,reset)


    for _, child in ipairs(panel:GetChildren()) do
        GUIScaler_ProcessPanel(child,force,reset)
        GUIScaler_RecursiveProcess(child,force,reset)
    end
end

function GUIScaler_Update(force,reset)
    local vguiTable = nil 
    recurseCount = 0
    local onlySpawn = onlySpawnmenu:GetInt()
    if onlySpawn > 0 then
 
        vguiTable = vgui.GetWorldPanel():Find("SpawnMenu")
        GUIScaler_RecursiveProcess(vguiTable,force,reset)
        if onlySpawn == 2 then            
            vguiTable = vgui.GetWorldPanel():Find("ContextMenu")
            GUIScaler_RecursiveProcess(vguiTable,force,reset)

        end
    else
        vguiTable = vgui.GetAll()            
        for _,panel in ipairs(vguiTable) do
            GUIScaler_ProcessPanel(panel,force,reset)
        end
    end
end

concommand.Add("guiscaler_update",function(ply,cmd,args) MsgC(Color(90,255,90,255),"Updated!\n") GUIScaler_Update(true) end)
concommand.Add("guiscaler_update_with_font",function() GUIScaler_Update(true) CreateFont() end)
concommand.Add("guiscaler_reset",function() GUIScaler_Update(true,true) end)

local guiscalerUpdated = false

local nextVGUICountUpdate = 0
local nextVGUICountUpdateTime = 0.1
local CurrentUpdateVGUICount = 0

local lastSignificantVGUIUpdate = 0

local green = Color(90,255,90)

hook.Add("PostRenderVGUI","GUIScaler_Init",function()
    if not guiscalerUpdated then
        guiscalerUpdated = true
        
        GUIScaler_Update()
       
        lastVguiCount = #vgui.GetAll()
        MsgC(green,"GUI SCALER INITIALIZED\n")
    else
        local curtime = CurTime()
        if curtime > nextVGUICountUpdate then
            CurrentUpdateVGUICount = #vgui.GetAll()
            nextVGUICountUpdate = curtime + nextVGUICountUpdateTime
            local dist = curtime - lastSignificantVGUIUpdate
            if dist > 10 then
                nextVGUICountUpdateTime = 1
            elseif dist > 25 then
                nextVGUICountUpdateTime = 3
            elseif dist > 50 then
                nextVGUICountUpdateTime = 5
            elseif dist < 10 then
                nextVGUICountUpdateTime = 0.1
            end
        end
        if curtime > nextVGUICheck and CurrentUpdateVGUICount > lastVguiCount then
            nextUpdate = curtime + 0.05
            nextVGUICheck = curtime + 0.07
            lastVguiCount = #vgui.GetAll()
            lastSignificantVGUIUpdate = curtime
        end
    end
end)
local debugging = false
local nextThink = 0
hook.Add("Think","guiscaler_think",function()
    if debugging then        
        if CurTime() > nextThink then
            nextThink = CurTime() + 1
            local mx, my = gui.MousePos()
            for _, panel in ipairs(vgui.GetAll()) do
                if not IsValid(panel) then continue end
                local x, y = panel:LocalToScreen(0, 0)
    
                if math.abs(mx - x) < 30 and math.abs(my - y) < 30 then
                    print(panel:GetName())
                    local lastlastParent = panel
                    local lastlastId = 0
                    local lastParent = panel
                    local lastId = 0
                    local parent = panel
                    local id = 0
                    for i = 1, 100 do
                        local p = parent:GetParent()
                        if not IsValid(p) then break end
                        lastlastParent = lastParent
                        lastlastId = lastId
                        lastParent = parent
                        lastId = id
                        parent = p
                        id = i
                    end
                    //print(parent:GetName(), panel.gScF)
                    LocalPlayer():ChatPrint("One before upmost parent: " .. panel:GetParent():GetParent():GetParent():GetName() .. " | " .. lastParent:GetName())
               
                    //print("Upmost parent:", parent:GetName(), id)
                end
            end
        end
    end
    if nextUpdate != -1 and CurTime() >= nextUpdate then
        GUIScaler_Update()
        nextUpdate = -1
    end
end)


local contextReset = false

hook.Add("OnContextMenuOpen","GUIScaler_ContextMenuOpen",function()
    -- Instantly update
    nextVGUICountUpdateTime = 0
    if onlySpawnmenu:GetInt() == 1 and not contextReset then
        contextReset = true
        vguiTable = vgui.GetWorldPanel():Find("SpawnMenu")
        GUIScaler_RecursiveProcess(vguiTable,true,"onlyFont")
 
    end
    if IsValid(contextBar) then
        panelConditionalResetFunctions.DMenuBar(contextBar)
    end
end)

hook.Add("OnSpawnMenuOpen","GUIScaler_OpenSpawnmenu",function()
    -- Instantly update
    nextVGUICountUpdateTime = 0

    if contextReset then
        GUIScaler_Update("onlyFont",false)
        contextReset = false
    end

    if IsValid(contextBar) then
        panelConditionalFunctions.DMenuBar(contextBar)
    end
    spawnmenuOpen = true
end)

hook.Add("OnSpawnMenuClose","GUIScaler_CloseSpawnmenu",function()
    spawnmenuOpen = false
end)