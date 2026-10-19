--[[
    Created by Adon1111222

    You can use any part of this code.
]]












AddCSLuaFile()

-- also check autorun/realisticvhscamera_autorun.lua

SWEP.PrintName	= "Real Camera"
SWEP.Category = "Other"
SWEP.Author = "" -- Free
SWEP.Purpose = "Take screenshots."
SWEP.Instructions = "Primary: Take screenshot, Secondary: Zoom"
SWEP.AdminOnly = false
SWEP.Spawnable	= true
SWEP.UseHands	= true
SWEP.DrawAmmo	= false

SWEP.ViewModelFOV	= 54
SWEP.Slot			= 0
SWEP.SlotPos		= 5

SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "none"

SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none"

SWEP.ViewModel = "models/weapons/c_arms_animations.mdl" -- none
SWEP.WorldModel = "models/MaxOfS2D/camera.mdl" -- default camera
SWEP.ShowWorldModel = true
SWEP.DrawCrosshair = true -- dont worry
SWEP.DisableDuplicator = true

local blur,gpos,gchance,algostren,blury,noise,noisemat,fader,faderval,matred,matgreen,matblue,customdate = nil,0,true,0,nil,nil,nil,0,0,nil,nil,nil,{date = "day.month.year",time = "hours:minutes"}

if CLIENT then
    blur = Material("pp/blurx") -- the server dont care
    blury = Material("pp/blury")
    noise = GetRenderTarget("realisticcamera/noise",64,64)
    noisemat = CreateMaterial("realisticcamera/noisemat","UnLitGeneric",{
        ["$basetexture"] = noise:GetName(),
        ["$translucent"] = 1
    })
    matred = CreateMaterial("realisticcamera/redmat","UnLitGeneric",{
        ["$basetexture"] = "vgui/white",
        ["$color2"] = "[1 0 0]",
        ["$ignorez"] = 1,
        ["$additive"] = 1
    })
    matgreen = CreateMaterial("realisticcamera/greenmat","UnLitGeneric",{
        ["$basetexture"] = "vgui/white",
        ["$color2"] = "[0 1 0]",
        ["$ignorez"] = 1,
        ["$additive"] = 1
    })
    matblue = CreateMaterial("realisticcamera/bluemat","UnLitGeneric",{
        ["$basetexture"] = "vgui/white",
        ["$color2"] = "[0 0 1]",
        ["$ignorez"] = 1,
        ["$additive"] = 1
    })
    refract = GetRenderTarget("realisticcamera/refract",ScrW(),ScrH())
    refractmat = CreateMaterial("realisticcamera/refractmat","g_refract",{
        ["$basetexture"] = "vgui/white",
        ["$fbtexture"] = render.GetScreenEffectTexture():GetName(),
        ["$refractamount"] = 0.3,
        ["$bluramount"] = 1,
        ["$normalmap"] = refract:GetName()
    })
    render.PushRenderTarget(refract)          
        render.Clear(127.5,127.5,0,255)
        for y = ScrH()-(ScrH()/25),ScrH()+(ScrH()/25) do
            render.SetViewPort(0,y,ScrW(),1)
            render.Clear(126+(y*4),127.5,0,0)
        end
        -- 127.5 - min, 255 - max.
    render.PopRenderTarget()
    surface.CreateFont("realisticcamera_vhsfont",{
        font = "Real Vhs Font", -- check resource/fonts
        extended = false,
        size = 120,
        weight = 500,
        blursize = 0,
        scanlines = 0,
        antialias = true,
        underline = false,
        italic = false,
        strikeout = false,
        symbol = false,
        rotary = false,
        shadow = true,
        additive = false,
        outline = false,
    })
    concommand.Add("realisticcamera_fadein",function()
        faderval = 1
        fader = 255
    end)
    concommand.Add("realisticcamera_fadeout",function()
        faderval = 2
        fader = 1
    end)
    concommand.Add("realisticcamera_setcustomdatestamp",function(_,_,_,args)
        local arg = tostring(args)
        local sstart = 1
        local send = #arg
        if arg != "" then
            if arg[1] == [["]] then
                sstart = 2
                send = #arg - 1
            end
            customdate = {date = string.sub(arg,sstart,string.find(arg," ")),time = string.sub(arg,string.find(arg," ")+1,send)}
            PrintTable(customdate)
        else
            print("usage: day.month.year hours:minutes")
        end
    end)
    concommand.Add("realisticcamera_menucustomdatestamp",function()
        local frame = vgui.Create("DFrame")
        frame:SetSize(512,256)
        frame:SetTitle("Real VHS Camera CDS Menu")
        frame:Center()
        frame:MakePopup()
        local label = vgui.Create("DLabel",frame)
        label:SetPos(25,25)
        label:SetText("So this is the menu that will make it more convenient to change the date stamp.")
        label:SizeToContents()
        local label = vgui.Create("DLabel",frame)
        label:SetPos(25,55)
        label:SetText("Minute:")
        label:SizeToContents()
        local minute = vgui.Create("DNumberWang",frame)
        minute:SetPos(75,50)
        minute:SetSize(45,26)
        minute:SetMin(0)
        minute:SetMax(60)
        local label = vgui.Create("DLabel",frame)
        label:SetPos(25,85)
        label:SetText("Hour:")
        label:SizeToContents()
        local hour = vgui.Create("DNumberWang",frame)
        hour:SetPos(75,80)
        hour:SetSize(45,26)
        hour:SetMin(0)
        hour:SetMax(24)
        local label = vgui.Create("DLabel",frame)
        label:SetPos(25,115)
        label:SetText("Day:")
        label:SizeToContents()
        local day = vgui.Create("DNumberWang",frame)
        day:SetPos(75,110)
        day:SetSize(45,26)
        day:SetMin(0)
        day:SetMax(31)
        local label = vgui.Create("DLabel",frame)
        label:SetPos(25,145)
        label:SetText("Month:")
        label:SizeToContents()
        local month = vgui.Create("DNumberWang",frame)
        month:SetPos(75,140)
        month:SetSize(45,26)
        month:SetMin(0)
        month:SetMax(12)
        local label = vgui.Create("DLabel",frame)
        label:SetPos(25,175)
        label:SetText("Year:")
        label:SizeToContents()
        local year = vgui.Create("DNumberWang",frame)
        year:SetPos(75,170)
        year:SetSize(45,26)
        year:SetMin(0)
        year:SetMax(9999)
        local button = vgui.Create( "DButton", frame )
        button:SetText("Set")
        button:SetPos(125,50)
        button:SetSize(50,25)
        button.DoClick = function()
            local dayval,monthval,yearval,hourval,minuteval = tostring(day:GetValue()),tostring(month:GetValue()),tostring(year:GetValue()),tostring(hour:GetValue()),tostring(minute:GetValue())
            if #dayval == 1 then
                dayval = "0"..dayval
            end
            if #monthval == 1 then
                monthval = "0"..monthval
            end
            if #yearval == 1 then
                yearval = "0"..yearval
            end
            if #hourval == 1 then
                hourval = "0"..hourval
            end
            if #minuteval == 1 then
                minuteval = "0"..minuteval
            end
            local arg = dayval.."."..monthval.."."..yearval.." "..hourval..":"..minuteval
            RunConsoleCommand("realisticcamera_setcustomdatestamp",arg)
            print(arg)
        end
        local label = vgui.Create("DLabel",frame)
        label:SetPos(25,210)
        label:SetText("Tip: You can hold down the arrows and scroll up or down to change the value.")
        label:SizeToContents()
    end)
end

function SWEP:SecondaryAttack()
    -- removes this tick sound
end

function SWEP:PrimaryAttack()
    self:GetOwner():ConCommand("jpeg") -- can be removed by alias
end

function SWEP:DrawHUD()
    if GetConVarNumber("realisticcamera_focus") == 1 then
        local dist = math.Clamp(LocalPlayer():GetEyeTrace().HitPos:Distance(LocalPlayer():EyePos())/16,1,12)
        DrawBokehDOF(20,0.5,dist)
    end
    if GetConVarNumber("realisticcamera_badcolor") == 1 then
        render.UpdateScreenEffectTexture(0)
        matred:SetTexture("$basetexture",render.GetScreenEffectTexture(0))
        matgreen:SetTexture("$basetexture",render.GetScreenEffectTexture(0))
        matblue:SetTexture("$basetexture",render.GetScreenEffectTexture(0))
        render.SetMaterial(matred)
        render.DrawScreenQuadEx(-8,0,ScrW()+16,ScrH())
        render.SetMaterial(matgreen)
        render.DrawScreenQuadEx(-8,0,ScrW()+16,ScrH())
        render.SetMaterial(matblue)
        render.DrawScreenQuadEx(-4,0,ScrW()+8,ScrH())
        DrawColorModify({
            ["$pp_colour_brightness"] = 0,
            ["$pp_colour_contrast"] = 0.82,
            ["$pp_colour_colour"] = 1
        })
    end
    if GetConVarNumber("realisticcamera_noise") == 1 then
        render.PushRenderTarget(noise)
            for x = 1,64 do
                for y = 1,64 do
                    render.SetViewPort(x,y,1,1)
                    render.Clear(math.random(1,155),math.random(1,155),math.random(1,155),GetConVarNumber("realisticcamera_noisealpha"),true,true)
                end
            end
        render.PopRenderTarget()
        render.SetMaterial(noisemat)
        render.DrawScreenQuad()
    end
    if GetConVarNumber("realisticcamera_plume") == 1 then
        DrawMotionBlur(0.15,8,0.001)
        render.UpdateScreenEffectTexture(0)
    end
    if GetConVarNumber("realisticcamera_datestamp") >= 1 then
        local datetime = "14:03"
        local date = "13.03.2007"
        if GetConVarNumber("realisticcamera_datestamp") == 2 then
            --shitcode
            local datestamp = util.DateStamp()
            local year = string.sub(datestamp,1,string.find(datestamp,"-")-1)
            local month = string.sub(datestamp,string.find(datestamp,"-")+1,string.find(datestamp,"-",string.find(datestamp,"-")+1)-1)
            local day = string.sub(datestamp,string.find(datestamp,"-",string.find(datestamp,"-")+1)+1,string.find(datestamp," ")-1)
            if #month == 1 then
                month = "0"..month
            end
            if #day == 1 then
                day = "0"..day
            end
            date = day.."."..month.."."..year

            local hour = string.sub(datestamp,string.find(datestamp," ")+1,string.find(datestamp,"-",#year+#month+#day+3)-1)
            local minutes = string.sub(datestamp,#year+#month+#day+#hour+4,string.find(datestamp,"-",#year+#month+#day+#hour+4)-1)
            if #hour == 1 then
                hour = "0"..hour
            end
            if #minutes == 1 then
                minutes = "0"..minutes
            end
            datetime = hour..":"..minutes
        end
        if GetConVarNumber("realisticcamera_datestamp") == 3 then
            datetime = customdate.time
            date = customdate.date
        end
        for i = 1,5 do
            draw.SimpleText(datetime,"realisticcamera_vhsfont",(ScrW()/5)+(2*i),(ScrH()/1.5)+(2*i),Color(10,10,10))
            draw.SimpleText(date,"realisticcamera_vhsfont",(ScrW()/6)+(2*i),(ScrH()/1.5)+70+(2*i),Color(10,10,10))
        end
        draw.SimpleText(datetime,"realisticcamera_vhsfont",(ScrW()/5),(ScrH()/1.5),Color(255,255,255))
        draw.SimpleText(date,"realisticcamera_vhsfont",(ScrW()/6),(ScrH()/1.5)+70,Color(255,255,255))
        render.UpdateScreenEffectTexture(0)
    end

    if faderval != 0 then
        draw.RoundedBox(0,0,0,ScrW(),ScrH(),Color(255,255,255,fader))
        if faderval == 1 then
            fader = fader - 1
        end
        if faderval == 2 then
            fader = fader + 1
        end
        if fader == 0 or fader == 255 then
            faderval = 0
        end
        render.UpdateScreenEffectTexture(0)
    end

    if GetConVarNumber("realisticcamera_badglitch") == 1 then
        if math.random(-GetConVarNumber("realisticcamera_badglitch_chance"),GetConVarNumber("realisticcamera_badglitch_chance")) == 0 then
            for i = 1,math.random(GetConVarNumber("realisticcamera_badglitch_min"),GetConVarNumber("realisticcamera_badglitch_max")) do
                local xglpos = math.random(0,ScrW()/4)
                local yglpos = math.random(0,ScrH()/4)*4
                local wgl = math.random(0,ScrW())
                local hgl = math.random(0,ScrH()/75)
                draw.RoundedBox(0,xglpos,yglpos,wgl,hgl,Color(math.random(10,200),math.random(10,200),math.random(10,200)))
                if math.random(1,10) == 5 then
                    draw.RoundedBox(0,xglpos+math.random(1,12),yglpos+math.random(1,12),wgl-math.random(12,20),hgl-math.random(8,20),Color(20,20,20))
                end
            end
        end
    end

    --bottom

    if GetConVarNumber("realisticcamera_bottom") >= 2 then
        if math.random(1,3) == 2 then
            refractmat:SetFloat("$refractamount",math.Rand(0.1,0.3))
        end
        render.SetMaterial(refractmat)
        render.DrawScreenQuad()
    end
    if GetConVarNumber("realisticcamera_bottom") == 1 then
        render.SetMaterial(blur)
        render.DrawScreenQuadEx(0,ScrH()-(ScrH()/25),ScrW(),(ScrH()/25))
    end
    if GetConVarNumber("realisticcamera_bottom") >= 3 then
        if math.random(1,7) == 4 then
            draw.RoundedBox(0,math.random(ScrW()/2,ScrW()),ScrH()-(ScrH()/25),(ScrW()/25)+math.random(1,60),2,Color(200,200,200))
            draw.RoundedBox(0,math.random(ScrW()/2,ScrW()),(ScrH()-(ScrH()/25))+1,(ScrW()/125)+math.random(1,60),2,Color(10,10,10))
        end
        if math.random(1,7) == 4 then
            draw.RoundedBox(0,math.random(-10,ScrW()/2),ScrH()-(ScrH()/25),(ScrW()/125)+math.random(1,70),2,Color(200,200,200))
            draw.RoundedBox(0,math.random(-10,ScrW()/2),(ScrH()-(ScrH()/25))+1,(ScrW()/125)+math.random(1,70),2,Color(10,10,10))
        end
    end
    if GetConVarNumber("realisticcamera_bottom") == 4 then
        if math.random(1,7) == 4 then
            draw.RoundedBox(0,0,ScrH()-(ScrH()/25),ScrW(),(ScrH()/25),Color(math.random(1,155),math.random(1,155),math.random(1,155),55))
        end
    end

    --
    
    if GetConVarNumber("realisticcamera_verticallines") == 1 then
        for x = 1,ScrW()/10 do
            draw.RoundedBox(0,x*10,0,1,ScrH(),Color(0,0,0,10))
        end
    end

    if GetConVarNumber("realisticcamera_left") == 1 then
        draw.RoundedBox(0,0,0,ScrW()/50,ScrH(),Color(0,0,0))
    end
    if GetConVarNumber("realisticcamera_right") == 1 then
        draw.RoundedBox(0,ScrW()-(ScrW()/75),0,(ScrW()/75)+1,ScrH(),Color(0,0,0))
    end
    render.UpdateScreenEffectTexture()
    blur:SetTexture("$basetexture",render.GetScreenEffectTexture())
    blur:SetFloat("$size",0.25)
    render.SetMaterial(blur)
    render.DrawScreenQuadEx(0,0,ScrW(),ScrH())
    render.UpdateScreenEffectTexture()
    DrawColorModify({
        ["$pp_colour_brightness"] = 0,
        ["$pp_colour_contrast"] = 0.25,
        ["$pp_colour_colour"] = 0
    })
    render.OverrideBlend(true,BLEND_SRC_COLOR,BLEND_SRC_COLOR,BLENDFUNC_ADD) -- bw+clr
    blur:SetTexture("$basetexture",render.GetScreenEffectTexture())
    blur:SetFloat("$size",1)
    render.SetMaterial(blur)
    render.DrawScreenQuadEx(0,0,ScrW(),ScrH())
    render.OverrideBlend(false)
    render.UpdateScreenEffectTexture()
    if GetConVarNumber("realisticcamera_glitch") == 1 then
        if gchance then
            draw.RoundedBox(25,gpos,ScrH()/3,100+math.random(-3,3),10,Color(255,255,255))
            draw.RoundedBox(25,gpos+20,(ScrH()/3)+5,20+math.random(-3,3),10,Color(255,255,255))
        end
        if gpos < ScrW()-1 then
            gpos = gpos+GetConVarNumber("realisticcamera_glitchspeed")
            if gpos >= ScrW()-1 then
                gpos = 0
                local chance = GetConVarNumber("realisticcamera_glitchchance")
                if chance == 1 then
                    gchance = true
                else
                    gchance = math.random(0,chance*2) == chance
                end
            end
        end
    end

    render.UpdateScreenEffectTexture()

    local blurval = GetConVarNumber("realisticcamera_blurscale")

    if GetConVarNumber("realisticcamera_blurscale") == 2 then
        blurval = math.Clamp((self:GetOwner():GetMaxHealth()-(self:GetOwner():Health()))/50,0.25,2)
    end

    blur:SetTexture("$basetexture",render.GetScreenEffectTexture())
    blur:SetFloat("$size",blurval*GetConVarNumber("realisticcamera_blurscale"))
    render.SetMaterial(blur)
    render.DrawScreenQuadEx(0,0,ScrW(),ScrH())
    DrawSharpen(1.2,1.2)
    
    if GetConVarNumber("realisticcamera_frame") == 1 then
        render.UpdateScreenEffectTexture()
        draw.RoundedBox(0,0,0,ScrW(),ScrH(),Color(10,10,10))
        blur:SetTexture("$basetexture",render.GetScreenEffectTexture())
        render.SetMaterial(blur)
        render.DrawScreenQuadEx((ScrW()/2)-(ScrW()/2.6),0,ScrW()/1.3,ScrH())
    end
    if GetConVarNumber("realisticcamera_frame") == 2 then
        draw.RoundedBox(0,0,0,ScrH()/4.6666,ScrH(),Color(10,10,10))
        draw.RoundedBox(0,ScrW()-ScrH()/4.6666,0,ScrW(),ScrH(),Color(10,10,10))
    end
    DrawColorModify({
        ["$pp_colour_brightness"] = GetConVarNumber("realisticcamera_pp_brightness"),
        ["$pp_colour_contrast"] = GetConVarNumber("realisticcamera_pp_contrast"),
        ["$pp_colour_colour"] = GetConVarNumber("realisticcamera_pp_color"), -- american shit
        ["$pp_colour_mulr"] = GetConVarNumber("realisticcamera_pp_color_r"),
        ["$pp_colour_mulg"] = GetConVarNumber("realisticcamera_pp_color_g"),
        ["$pp_colour_mulb"] = GetConVarNumber("realisticcamera_pp_color_b")
    })


    if GetConVarNumber("realisticcamera_blury") > 0 then
        render.UpdateScreenEffectTexture()
        blury:SetTexture("$basetexture",render.GetScreenEffectTexture())
        blury:SetFloat("$size",GetConVarNumber("realisticcamera_blury"))
        render.SetMaterial(blury)
        render.DrawScreenQuadEx(0,0,ScrW(),ScrH())
    end

    if GetConVarNumber("realisticcamera_interlaced") > 0 then
        local interlaced = 255-(GetConVarNumber("realisticcamera_interlaced")*255)
        for y = 1,ScrH()/4 do
            draw.RoundedBox(0,0,y*4,ScrW(),1,Color(interlaced,interlaced,interlaced))
        end
    end

    -- img jitter

    if GetConVarNumber("realisticcamera_jitter") == 1 then

        local jitter = 0
        local algotype = GetConVarNumber("realisticcamera_jitter_algorithm")
        local algofreq = GetConVarNumber("realisticcamera_jitter_freq")

        if GetConVarNumber("realisticcamera_jitter_random") == 1 then
            if math.random(1,1000) == 500    then
                algostren = math.random(10,40)
            end
            algostren = math.Clamp(algostren-0.1,0,100)
        else
            algostren = GetConVarNumber("realisticcamera_jitter_strength")
        end

        if algotype == 1 then
            jitter = math.cos(CurTime()*algofreq)*algostren
        end

        if algotype == 2 then
            jitter = math.sin(CurTime()*algofreq)*algostren
        end

        if algotype == 3 then
            jitter = math.random(-algofreq/2,algofreq/2)*algostren
        end

        if GetConVarNumber("realisticcamera_microjitter") == 1 then
            jitter = jitter+(math.cos(CurTime()*50)*2)
        end

        render.UpdateScreenEffectTexture()
        blur:SetTexture("$basetexture",render.GetScreenEffectTexture())
        blur:SetFloat("$size",0)
        render.SetMaterial(blur)
        render.DrawScreenQuadEx(0,jitter,ScrW(),ScrH())
        render.DrawScreenQuadEx(0,jitter+ScrH(),ScrW(),ScrH())
        render.DrawScreenQuadEx(0,jitter-ScrH(),ScrW(),ScrH())
    end
end

function SWEP:CalcView(ply,pos,ang,fov)
    if GetConVarNumber("realisticcamera_viewanimation") == 1 then
        if not LocalPlayer().m_bWasNoclipping then
            ang.p = ang.p + WorldToLocal(ply:GetVelocity(),Angle(),Vector(),ply:EyeAngles()).x/25
            ang.r = ang.r - WorldToLocal(ply:GetVelocity(),Angle(),Vector(),ply:EyeAngles()).y/25
        end
        if GetConVarNumber("realisticcamera_shake") == 1 then -- only by user agreement
            ang.p = ang.p + (math.cos(CurTime()*5)/20)-0.5
            ang.y = ang.y - (math.sin(CurTime()*5)/20)-0.5
            if LocalPlayer().m_bWasNoclipping then -- noclip var
                ang.p = ang.p + (math.cos(CurTime()*5)/20)-0.5
                ang.y = ang.y - (math.sin(CurTime()*5)/20)-0.5
            else
                ang.p = ang.p + (((math.cos(CurTime()*5)/20)-0.5)*4)
                ang.y = ang.y - (((math.sin(CurTime()*5)/20)-0.5)*4)
            end
        end
        return pos+ply:GetVelocity()/50,ang,fov
    end
end

function SWEP:DoDrawCrosshair()
    return GetConVarNumber("realisticcamera_crosshair") == 0
end

function SWEP:FreezeMovement()
    local p=self.Owner
    if GetConVarNumber("realisticcamera_zoomenabled") == 1 then
        if p:KeyDown(2048) or p:KeyReleased(2048) then
            return true
        end
    end
	return false
end

function SWEP:Tick()
    local p=self.Owner
	if p:KeyDown(2048) and GetConVarNumber("realisticcamera_zoomenabled") == 1 then
		p:SetFOV(math.Clamp(p:GetFOV()+p:GetCurrentCommand():GetMouseY()*0.01,1,GetConVarNumber("fov_desired")))
	end
end

function SWEP:HUDShouldDraw(hudname)
	if GetConVarNumber("realisticcamera_hud") == 0 then
        if hudname == "CHudChat" then
            return false
        end
    end
    if GetConVarNumber("realisticcamera_hud2") == 0 then
        if hudname == "CHudAmmo" or hudname == "CHudBattery" or hudname == "CHudHealth" then
            return false
        end
    end
end



-- created by myself