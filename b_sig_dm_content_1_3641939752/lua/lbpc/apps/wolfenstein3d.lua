table.insert(PCMOD_APPS, table.Count(PCMOD_APPS), {
    ['meta'] = {
        ['name'] = "Wolfenstein3D",
        ['icon'] = "lambda/Wolfenstein3D.png"
    },
    ['run'] = function(AppLauncher, Desktop)
        AppLauncher:Remove()
                        
        local Browser = vgui.Create("DFrame", Desktop)
        Browser:SetSize(650, 434)
        Browser:Center()
        Browser:SetTitle("Wolfenstein3D")
        Browser:SetIcon("lambda/Wolfenstein3D.png")
        Browser:SetSizable(false)
                        
        local html = vgui.Create("DHTML", Browser)
        html:Dock(FILL)
        html:OpenURL("https://www.retrogames.cz/play_408-DOS.php")
    end
})

 
