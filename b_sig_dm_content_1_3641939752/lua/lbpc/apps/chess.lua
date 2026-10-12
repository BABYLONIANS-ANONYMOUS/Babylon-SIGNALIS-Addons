table.insert(PCMOD_APPS, table.Count(PCMOD_APPS), {
    ['meta'] = {
        ['name'] = "Chess",
        ['icon'] = "lambda/Chess.png"
    },
    ['run'] = function(AppLauncher, Desktop)
        AppLauncher:Remove()
                        
        local Browser = vgui.Create("DFrame", Desktop)
        Browser:SetSize(650, 434)
        Browser:Center()
        Browser:SetTitle("Chess")
        Browser:SetIcon("lambda/Chess.png")
        Browser:SetSizable(false)
                        
        local html = vgui.Create("DHTML", Browser)
        html:Dock(FILL)
        html:OpenURL("https://igryzuma.net/61_shahmaty-onlayn-igrat-s-kompyuterom-besplatno-na-ves-ekran")
    end
})

 
