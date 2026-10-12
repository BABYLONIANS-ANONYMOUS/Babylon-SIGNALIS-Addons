table.insert(PCMOD_APPS, table.Count(PCMOD_APPS), {
    ['meta'] = {
        ['name'] = "MINESWEEPER",
        ['icon'] = "lambda/mindsweeper.png"
    },
    ['run'] = function(AppLauncher, Desktop)
        AppLauncher:Remove()
                        
        local Browser = vgui.Create("DFrame", Desktop)
        Browser:SetSize(650, 434)
        Browser:Center()
        Browser:SetTitle("MINESWEEPER")
        Browser:SetIcon("lambda/mindsweeper.png")
        Browser:SetSizable(false)
                        
        local html = vgui.Create("DHTML", Browser)
        html:Dock(FILL)
        html:OpenURL("https://minesweepergame.net/")
    end
})

 
