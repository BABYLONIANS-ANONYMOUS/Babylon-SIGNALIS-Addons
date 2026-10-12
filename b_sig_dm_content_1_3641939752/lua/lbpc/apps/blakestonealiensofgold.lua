table.insert(PCMOD_APPS, table.Count(PCMOD_APPS), {
    ['meta'] = {
        ['name'] = "BlakeStoneAliensofGold",
        ['icon'] = "lambda/bsaog.png"
    },
    ['run'] = function(AppLauncher, Desktop)
        AppLauncher:Remove()
                        
        local Browser = vgui.Create("DFrame", Desktop)
        Browser:SetSize(650, 434)
        Browser:Center()
        Browser:SetTitle("BlakeStoneAliensofGold")
        Browser:SetIcon("lambda/bsaog.png")
        Browser:SetSizable(false)
                        
        local html = vgui.Create("DHTML", Browser)
        html:Dock(FILL)
        html:OpenURL("https://www.retrogames.cz/play_576-DOS.php")
    end
})

 
