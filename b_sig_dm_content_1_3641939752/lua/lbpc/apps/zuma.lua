table.insert(PCMOD_APPS, table.Count(PCMOD_APPS), {
    ['meta'] = {
        ['name'] = "ZUMA",
        ['icon'] = "lambda/zuma.png"
    },
    ['run'] = function(AppLauncher, Desktop)
        AppLauncher:Remove()
                        
        local Browser = vgui.Create("DFrame", Desktop)
        Browser:SetSize(650, 434)
        Browser:Center()
        Browser:SetTitle("ZUMA")
        Browser:SetIcon("lambda/zuma.png")
        Browser:SetSizable(false)
                        
        local html = vgui.Create("DHTML", Browser)
        html:Dock(FILL)
        html:OpenURL("https://igryzuma.net/22_zuma_lyagushka")
    end
})

 
