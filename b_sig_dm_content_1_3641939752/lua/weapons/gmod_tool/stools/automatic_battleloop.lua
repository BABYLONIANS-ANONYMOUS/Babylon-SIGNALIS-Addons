--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Ambience Loop"
TOOL.Command		= nil
TOOL.ConfigName		= nil

TOOL.ClientConVar["mode"] = "0"
TOOL.ClientConVar["always"] = "1"
TOOL.ClientConVar["playplayer"] = "0"
TOOL.ClientConVar["mintime"] = "0"
TOOL.ClientConVar["maxtime"] = "0"
TOOL.ClientConVar["on"] = ""
TOOL.ClientConVar["off"] = ""

if ( CLIENT ) then
	language.Add( "Tool.Automatic_BattleLoop.name", "Ambience Loop Tool" )
	language.Add( "Tool.Automatic_BattleLoop.desc", "Create sonorous war environments or others." )--Crea ambientes sonoros de guerra u otros
	language.Add( "Tool.Automatic_BattleLoop.0", "Choose the theme in the tool menu." )--Elige el tema en el menu de la herramienta
end

cleanup.Register( "mybattleloop" )

if SERVER then
        local BattleLoop = {}
	
	local function Save( save )
	
		saverestore.WriteTable( BattleLoop, save )
		
	end
	
	local function Restore( restore )
	
		BattleLoop = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "BattleLoop", Save )
	saverestore.AddRestoreHook( "BattleLoop", Restore )

function makebattleloop(mybattleloop,ply,mode,on,off,always,playplayer,min,max)
	mybattleloop:SetMode( mode )
	mybattleloop:SetAlways( always )
	mybattleloop:SetPlayPlayers( playplayer )
	mybattleloop:SetMinTime( min )
	mybattleloop:SetMaxTime( max )
	mybattleloop:BindingNumpads(ply:EntIndex(), on, off)
end

function TOOL:LeftClick(trace)
		if (!trace.HitWorld) then
			return false
		end

		if CLIENT then
			return true 
		end

		local ply = self:GetOwner()

        self.hitpos = trace.HitPos
        self.hitpos = hitpos             
                         
		local mode = self:GetClientNumber("mode")
		local on = self:GetClientNumber("on")
		local off = self:GetClientNumber("off")
		local always = self:GetClientNumber("always")
		local playplayer = self:GetClientNumber("playplayer")
		local min = self:GetClientNumber("mintime")
		local max = self:GetClientNumber("maxtime")
		if min > max then
	        ply:PrintMessage(HUD_PRINTTALK, "Error: The minimum time can not exceed to the maximum time")--El tiempo minimo no puede exceder al tiempo maximo
			return
		elseif max > 0 && (mode == 19 || mode == 20 || mode == 21 || mode == 33 || mode == 35 || mode == 38 || mode == 42) then
			ply:PrintMessage(HUD_PRINTTALK, "Error: The chosen environment is not valid to modify the playback times. Please set both values ​​to 0 (Min/MaxTime)")--El tiempo minimo no puede exceder al tiempo maximo
			return
	  	elseif max > 0 then
	  		ply:PrintMessage(HUD_PRINTTALK, "Warning: The playback times of this sound emitter have been modified!!!")--¡los tiempos de reproducción de este emisor han sido modificados!
	  	end

		local mybattleloop = ents.Create("battleloop")
		mybattleloop:SetPos(trace.HitPos + Vector(0,0,12))
		mybattleloop:SetAngles(ply:GetAngles())
		makebattleloop(mybattleloop,ply,mode,on,off,always,playplayer,min,max)
		mybattleloop:Spawn()
	    mybattleloop:Activate()
        self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("mybattleloop");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(mybattleloop);
		undo.SetCustomUndoText("Undone Battle Loop")
		undo.Finish();

        ply:AddCount( "BattleLoop", mybattleloop )
		ply:AddCleanup( "BattleLoop", mybattleloop )
		
		local index = ply:UniqueID()
		BattleLoop[ index ] 			= BattleLoop[ index ] or {}
		BattleLoop[ index ][1] 	= BattleLoop[ index ][1] or {}
		table.insert( BattleLoop[ index ][1], mybattleloop )

        return true
	end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<"})
	self:AddControl("Label", {Text = "------------------------------------------"})
	self:AddControl("Label", {Text = "Warning:"})--Advertencia
	self:AddControl("Label", {Text = "Some Sounds will not stop instantly."})--Algunos Sonidos no se detendran al instante
	self:AddControl("Label", {Text = "------------------------------------------"})
	local combobox1 = {Label = "Theme/Environment", MenuButton = "0", Options = {}}--Tema de ambiente
		combobox1.Options["Aggressive Battle"] = {Automatic_BattleLoop_mode = "0"}--Batalla Agresiva
		combobox1.Options["Battle"] = {Automatic_BattleLoop_mode = "1"}--Batalla
		combobox1.Options["Riot and shooting"] = {Automatic_BattleLoop_mode = "2"}--Revueltas y disparos
		combobox1.Options["Debris"] = {Automatic_BattleLoop_mode = "3"}--Escombros
		combobox1.Options["APCs and Combine Helicopters"] = {Automatic_BattleLoop_mode = "4"}--APCs y Helicopteros Combine
		combobox1.Options["Marches"] = {Automatic_BattleLoop_mode = "5"}--Marchas
		combobox1.Options["Fast marches"] = {Automatic_BattleLoop_mode = "6"}--Marchas rapidas
		combobox1.Options["Antlion Valley"] = {Automatic_BattleLoop_mode = "7"}--Valle Antlion
		combobox1.Options["Birds"] = {Automatic_BattleLoop_mode = "8"}--Aves
		combobox1.Options["Seagulls"] = {Automatic_BattleLoop_mode = "9"}--Gaviotas
		combobox1.Options["Antlions fighting (Inside)"] = {Automatic_BattleLoop_mode = "10"}--Antlions luchando (Adentro)
		combobox1.Options["Zombies fighting / called (Inside / Away)"] = {Automatic_BattleLoop_mode = "11"}--Zombies luchando/llamados (Adentro/Lejos)
		combobox1.Options["Combine Soldiers (Inside)"] = {Automatic_BattleLoop_mode = "12"}--Combine Soldiers (Adentro)
		combobox1.Options["Aggressive Battle (Inside)"] = {Automatic_BattleLoop_mode = "13"}--Batalla Agresiva (Adentro)
		combobox1.Options["Battle (Inside)"] = {Automatic_BattleLoop_mode = "14"}--Batalla (Adentro)
		combobox1.Options["Thunders"] = {Automatic_BattleLoop_mode = "15"}--Truenos
		combobox1.Options["Portals Storms"] = {Automatic_BattleLoop_mode = "16"}--Tormenta de Portales
		combobox1.Options["Portals"] = {Automatic_BattleLoop_mode = "17"}--Portales
		combobox1.Options["Striders"] = {Automatic_BattleLoop_mode = "18"}--Zancudos
		combobox1.Options["Desertic"] = {Automatic_BattleLoop_mode = "19"}--Desertico
		combobox1.Options["Night Desertic"] = {Automatic_BattleLoop_mode = "20"}--Desertico Nocturno
		combobox1.Options["Toxic Waste"] = {Automatic_BattleLoop_mode = "21"}--Basura Toxica
		combobox1.Options["Sounds of Fear"] = {Automatic_BattleLoop_mode = "22"}--Sonidos de Miedo
		combobox1.Options["Flies"] = {Automatic_BattleLoop_mode = "23"}--Moscas
		combobox1.Options["Rats"] = {Automatic_BattleLoop_mode = "24"}--Ratas
		combobox1.Options["Emergency sirens"] = {Automatic_BattleLoop_mode = "25"}--Sirenas de emergencias
		combobox1.Options["Jets Bombing"] = {Automatic_BattleLoop_mode = "26"}--Jets Bombardeando
		combobox1.Options["Mortars"] = {Automatic_BattleLoop_mode = "27"}--Morteros
		combobox1.Options["Vehicles passing"] = {Automatic_BattleLoop_mode = "28"}--Vehiculos pasando
		combobox1.Options["Air force jets flying"] = {Automatic_BattleLoop_mode = "29"}--Jets de la fuerza aerea volando
		combobox1.Options["A10 aircraft flying"] = {Automatic_BattleLoop_mode = "30"}--Aviones A10 volando
		combobox1.Options["Military helicopters flying"] = {Automatic_BattleLoop_mode = "31"}--Helicopteros militares volando
		combobox1.Options["Small helicopters flying"] = {Automatic_BattleLoop_mode = "32"}--Helicopteros pequeños volando
		combobox1.Options["City alarm in emergency"] = {Automatic_BattleLoop_mode = "33"}--Alarma de ciudad en emergencia
		combobox1.Options["Evacuation message"] = {Automatic_BattleLoop_mode = "34"}--Mensaje de evacuacion
		combobox1.Options["Strong disturbances"] = {Automatic_BattleLoop_mode = "35"}--Disturbios fuertes / Multitudes en panico
		combobox1.Options["Soldiers - Shooting in streets 1"] = {Automatic_BattleLoop_mode = "36"}--Soldados - Disparos en calles 1
		combobox1.Options["Soldiers - Shooting in streets 2"] = {Automatic_BattleLoop_mode = "37"}--Soldados - Disparos en calles 2
		combobox1.Options["Mega War"] = {Automatic_BattleLoop_mode = "38"}--Mega Guerra
		combobox1.Options["City alarm under attack/nuclear"] = {Automatic_BattleLoop_mode = "39"}--Alarma de ciudad bajo ataque/peligro nuclear
		combobox1.Options["City alarm air attack"] = {Automatic_BattleLoop_mode = "40"}--Alarma de ataque aereo
		combobox1.Options["Random alarm AirAttack/Nuclear/Evacuation"] = {Automatic_BattleLoop_mode = "41"}--Alarma ataque aereo/evacuacion/nuclear aleatoria
		combobox1.Options["Military Radio Chatter in war"] = {Automatic_BattleLoop_mode = "42"}--Military Radio Chatter in war
		combobox1.Options["Shots and Explosions (distant-L4D)"] = {Automatic_BattleLoop_mode = "43"}--Disparos y explociones (distantes)

	self:AddControl("ComboBox", combobox1)
	self:AddControl("CheckBox", {Label = "Always playing", Type = "Integer", Command = "Automatic_BattleLoop_always"})--Siempre sonando
	self:AddControl("CheckBox", {Label = "Play in players positions", Type = "Integer", Command = "Automatic_BattleLoop_playplayer"})--Reproducir en posiciones de jugadores
	self:AddControl("Numpad", {Label = "#Play", Label2 = "#Stop", Command = "Automatic_BattleLoop_on", Command2 = "Automatic_BattleLoop_off", ButtonSize = 22})

	local time = self:AddControl("ControlPanel", {Label = "Time Control (Dangerous configurations)", Closed = true})
	time:AddControl("Label", {Text = "Min/MaxTime = 0: The predefined time for that environment theme will be used (Recommended)"})
	time:AddControl("Label", {Text = "The time between each sound playback will be random between the minimum and maximum time"})
	time:AddControl("Slider", {Label = "Min Time (Seconds)", min = 0, max = 1000, Type = "Integer", Command = "Automatic_BattleLoop_mintime"})--Tiempo minimo
	time:AddControl("Slider", {Label = "Max Time (Seconds)", min = 0, max = 1000, Type = "Integer", Command = "Automatic_BattleLoop_maxtime"})--Tiempo maximo
	time:AddControl("Label", {Text = "Warning!!!"})--Advertencia
	time:AddControl("Label", {Text = "There are sounds that have a specific duration, so it is not recommended to change playback times between sounds unless you are sure what you are doing."})
	time:AddControl("Label", {Text = "MinTime/MaxTime = 0: The predefined time for that environment theme will be used (Recommended). "})
	time:AddControl("Label", {Text = "Unless you are absolutely sure, LEAVE BOTH TIMES AT 0. Otherwise it could cause sound defects, playback errors and overlapping sounds."})
end