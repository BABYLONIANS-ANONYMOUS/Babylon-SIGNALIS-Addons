--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Shake Players Control"
TOOL.Command		= nil
TOOL.ConfigName		= nil

TOOL.ClientConVar["amplitude"] = "8"
TOOL.ClientConVar["radius"] = "1000"
TOOL.ClientConVar["duration"] = "5"
TOOL.ClientConVar["frequency"] = "128"

TOOL.ClientConVar["rangeactivate"] = "0"
TOOL.ClientConVar["range"] = "500"

TOOL.ClientConVar["cicler"] = "0"
TOOL.ClientConVar["ciclerintervalmin"] = "6"
TOOL.ClientConVar["ciclerintervalmax"] = "12"

TOOL.ClientConVar["sound"] = "0"

TOOL.ClientConVar["key"] = "0"
TOOL.ClientConVar["keyoff"] = "0"

if ( CLIENT ) then
	language.Add( "Tool.Automatic_ShakeControl.name", "Shake Players Control" )
	language.Add( "Tool.Automatic_ShakeControl.desc", "Create shakes with sounds in players." )--Crea temblores con sonidos en los jugadores
	language.Add( "Tool.Automatic_ShakeControl.0", "Choose the duration, radio and more options in the tool menu." )--Elige la duracion, radio y mas opciones en el menu de la herramienta

	language.Add( "Tool.Automatic_ShakeControl.ciclerintervalmin", "Min interval" )--Minimum interval between repetitions
	language.Add( "Tool.Automatic_ShakeControl.ciclerintervalmin.help", "Minimum interval between repetitions")

	language.Add( "Tool.Automatic_ShakeControl.ciclerintervalmax", "Max interval" )--Maximun interval between repetitions
	language.Add( "Tool.Automatic_ShakeControl.ciclerintervalmax.help", "Maximun interval between repetitions")


end

cleanup.Register( "myshake" )

if SERVER then
        local ShakeControl = {}
	
	local function Save( save )
	
		saverestore.WriteTable( ShakeControl, save )
		
	end
	
	local function Restore( restore )
	
		ShakeControl = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "ShakeControl", Save )
	saverestore.AddRestoreHook( "ShakeControl", Restore )

function makeshakecontrol(myshake,ply,amplitude,radius,duration,frequency,rangeactivate,range,key,keyoff,cicler,ciclerintervalmin,ciclerintervalmax,sound)
	myshake:SetAmplitude( amplitude )
	myshake:SetRadius( radius )
	myshake:SetDuration( duration )
	myshake:SetFrequency( frequency )

	myshake:SetActivateRange( rangeactivate )
	myshake:SetRange( range )

	myshake:SetCiclerMode( cicler )
	myshake:SetCiclerIntervalMin( ciclerintervalmin )
	myshake:SetCiclerIntervalMax( ciclerintervalmax )

	myshake:SetExplosionSound( sound )
	myshake:BindingNumpads(ply:EntIndex(), key, keyoff)
end

function TOOL:LeftClick(trace)
		if (!trace.HitWorld) then
			return false
		end

		if (CLIENT) then
			return true 
		end

		local ply = self:GetOwner()

                self.hitpos = trace.HitPos
                self.hitpos = hitpos             
                         
		local amplitude = self:GetClientNumber("amplitude")
		local radius = self:GetClientNumber("radius")
		local duration = self:GetClientNumber("duration")
		local frequency = self:GetClientNumber("frequency")
		local rangeactivate = self:GetClientNumber("rangeactivate")
		local range = self:GetClientNumber("range")
		local cicler = self:GetClientNumber("cicler")
		local ciclerintervalmin = self:GetClientNumber("ciclerintervalmin")
		local ciclerintervalmax = self:GetClientNumber("ciclerintervalmax")
		local sound = self:GetClientNumber("sound")
		local key = self:GetClientNumber("key")
		local keyoff = self:GetClientNumber("keyoff")

		if amplitude <= 0 then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Amplitude less than or equal to 0")--Amplitud menor o igual a 0
			return
		end
		if radius <= 0 then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Radius less than or equal to 0")--Radio menor o igual a 0
			return
		end
		if duration <= 0 then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Duration less than or equal to 0")--Duracion menor o igual a 0
			return
		end
		if frequency <= 0 then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Frequency less than or equal to 0")--Frecuencia menor o igual a 0
			return
		end

		if ciclerintervalmin >= ciclerintervalmax then
			ply:PrintMessage(HUD_PRINTTALK, "Error: The minimum time interval can not match or exceed the maximum time interval.")--El intervalo de tiempo minimo no puede igualar o superar al intervalo de tiempo maximo
			return
		end

		local myshake = ents.Create("auto_shakecontrol")
		myshake:SetPos(trace.HitPos + Vector(0,0,12))
		myshake:SetAngles(ply:GetAngles())

		makeshakecontrol(myshake,ply,amplitude,radius,duration,frequency,rangeactivate,range,key,keyoff,cicler,ciclerintervalmin,ciclerintervalmax,sound)

		myshake:Spawn()
	    myshake:Activate()

        self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("myshake");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myshake);
		undo.SetCustomUndoText("Undone Shake Player Control")
		undo.Finish();

        ply:AddCount( "ShakeControl", myshake )
		ply:AddCleanup( "ShakeControl", myshake )
		
		local index = ply:UniqueID()
		ShakeControl[ index ] 			= ShakeControl[ index ] or {}
		ShakeControl[ index ][1] 	= ShakeControl[ index ][1] or {}
		table.insert( ShakeControl[ index ][1], myshake )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("Label", {Text = "============OPTIONS============="})--==============OPCIONES==============
	self:AddControl("Slider", {Label = "Amplitude", min = 1, max = 16, Type = "Integer", Command = "Automatic_ShakeControl_amplitude"})
	self:AddControl("Slider", {Label = "Radius", min = 1, max = 5000, Type = "Integer", Command = "Automatic_ShakeControl_radius"})
	self:AddControl("Slider", {Label = "Duration", min = 1, max = 30, Type = "Integer", Command = "Automatic_ShakeControl_duration"})
	self:AddControl("Slider", {Label = "Frequency", min = 1, max = 255, Type = "Integer", Command = "Automatic_ShakeControl_frequency"})
	self:AddControl("Label", {Text = "=========ACTIVATION MODE=========="})--=========MODO DE ACTIVACION=========
	self:AddControl("Numpad", {Label = "Start", Label2 = "Stop", Command = "Automatic_ShakeControl_key", Command2 = "Automatic_ShakeControl_keyoff", ButtonSize = 22})
	self:AddControl("CheckBox", {Label = "Start by range (No Numpad)", Type = "Integer", Command = "Automatic_ShakeControl_rangeactivate"})--Iniciar por rango (No Numpad)
	self:AddControl("Slider", {Label = "Range", min = 0, max = 5000, Type = "Integer", Command = "Automatic_ShakeControl_range"})
	self:AddControl("Label", {Text = "==========CICLER MODE==========="})--=============MODO CICLO=============
	self:AddControl("Label", {Text = "The Cycler mode allows the shake to be repeated infinitely many times while the player is within range or the effect is not disabled by numpad, the time interval between repetitions can be established."})--El modo ciclo permite al temblor repetirse infinita cantidad de veces mientras el jugador este dentro del rango de alcance o el efecto no se desactive por numpad, se puede establecer el intervalo de tiempo entre repeticiones
	self:AddControl("Label", {Text = "WARNING: In case of wanting to perform the shake only once, the cycler mode must be deactivated."})
	self:AddControl("CheckBox", {Label = "Enable Cycler mode", Type = "Integer", Command = "Automatic_ShakeControl_cicler"})
	self:AddControl("Slider", {Label = "#Tool.Automatic_ShakeControl.ciclerintervalmin", min = 1, max = 5000, Type = "Float", Command = "Automatic_ShakeControl_ciclerintervalmin", Help = true})--Intervalo minimo entre repeticiones
	self:AddControl("Slider", {Label = "#Tool.Automatic_ShakeControl.ciclerintervalmax", min = 1, max = 5000, Type = "Float", Command = "Automatic_ShakeControl_ciclerintervalmax", Help = true})--Intervalo maximo entre repeticiones
	self:AddControl("Label", {Text = "==============SOUNDS============"})--===============SONIDOS==============
	local combobox1 = {Label = "Shake sound", MenuButton = "0", Options = {}}
		combobox1.Options["None"] = {Automatic_ShakeControl_sound = "0"}
		combobox1.Options["Citadel Explosion"] = {Automatic_ShakeControl_sound = "1"}--Explosion de ciudadela
		combobox1.Options["Explosion remoteness"] = {Automatic_ShakeControl_sound = "2"}--Explosion lejana
		combobox1.Options["Explosion (debris)"] = {Automatic_ShakeControl_sound = "3"}--Explosion (escombros)
		combobox1.Options["Explosion (vehicle)"] = {Automatic_ShakeControl_sound = "4"}--Explosion (vehiculo)
		combobox1.Options["Explosion (crystals)"] = {Automatic_ShakeControl_sound = "5"}--Explosion (cristales)
		combobox1.Options["Explosion (cannon)"] = {Automatic_ShakeControl_sound = "6"}--Explosion (cañon)
		combobox1.Options["Explosion (flames)"] = {Automatic_ShakeControl_sound = "7"}--Explosion (llamas)
		combobox1.Options["Explosion (energy)"] = {Automatic_ShakeControl_sound = "8"}--Explosion (energia)
		combobox1.Options["Explosion (remoteness)"] = {Automatic_ShakeControl_sound = "9"}--Explosion (lejania)
		combobox1.Options["Electric Explosion"] = {Automatic_ShakeControl_sound = "10"}--Explosion electrica
		combobox1.Options["Gunship Crash"] = {Automatic_ShakeControl_sound = "11"}--Choque de gunship
		combobox1.Options["Canister Crash"] = {Automatic_ShakeControl_sound = "12"}--Choque de canister
		combobox1.Options["Electric shock"] = {Automatic_ShakeControl_sound = "13"}--Descarga electrica
		combobox1.Options["Grenade Explosion"] = {Automatic_ShakeControl_sound = "14"}--Explosion granada
		combobox1.Options["Mortar Explosion"] = {Automatic_ShakeControl_sound = "15"}--Explosion de mortar
		combobox1.Options["Explosion (air projectile)"] = {Automatic_ShakeControl_sound = "16"}--Explosion (projectil aereo)
		combobox1.Options["Flying jet"] = {Automatic_ShakeControl_sound = "17"}--Turbina de jet
		combobox1.Options["Explosion (missile)"] = {Automatic_ShakeControl_sound = "18"}--Explosion (misil)
	self:AddControl("ComboBox", combobox1)
end