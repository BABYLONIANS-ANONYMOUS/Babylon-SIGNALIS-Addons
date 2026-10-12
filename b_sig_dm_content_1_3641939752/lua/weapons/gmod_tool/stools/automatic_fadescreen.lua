--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Fade Players Screen"
TOOL.Command		= nil
TOOL.ConfigName		= nil

TOOL.ClientConVar["timehold"] = "0.5"
TOOL.ClientConVar["timeeffect"] = "0.5"
TOOL.ClientConVar["colorR"] = "0"
TOOL.ClientConVar["colorG"] = "0"
TOOL.ClientConVar["colorB"] = "0"
TOOL.ClientConVar["alpha"] = "255"

TOOL.ClientConVar["rangeactivate"] = "1"
TOOL.ClientConVar["range"] = "500"

TOOL.ClientConVar["cicler"] = "0"
TOOL.ClientConVar["ciclerinterval"] = "0.1"

TOOL.ClientConVar["teleportsound"] = "0"
TOOL.ClientConVar["heartsound"] = "0"
TOOL.ClientConVar["heartsoundduration"] = "5"
TOOL.ClientConVar["breathsound"] = "0"
TOOL.ClientConVar["breathsoundduration"] = "5"

TOOL.ClientConVar["key"] = ""
TOOL.ClientConVar["keyoff"] = ""

if ( CLIENT ) then

	language.Add( "Tool.Automatic_FadeScreen.name", "Fade Players Screen Tool" )
	language.Add( "Tool.Automatic_FadeScreen.desc", "Create shutdown effects in the players view." )--Crea efectos de apagado en la vista de los jugadores
	language.Add( "Tool.Automatic_FadeScreen.0", "Choose the color, sounds and more options in the tool menu." )--Elige el color, sonidos y mas opciones en el menu de la herramienta

	language.Add( "Tool.Automatic_FadeScreen.ciclerinterval", "Interval" )--Minimun amount of missiles per attack
	language.Add( "Tool.Automatic_FadeScreen.ciclerinterval.help", "Interval between effect repetitions")
end

cleanup.Register( "myfadescreen" )

if SERVER then
        local FadeScreen = {}
	
	local function Save( save )
	
		saverestore.WriteTable( FadeScreen, save )
		
	end
	
	local function Restore( restore )
	
		FadeScreen = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "FadeScreen", Save )
	saverestore.AddRestoreHook( "FadeScreen", Restore )

function makefadescreen(myfadescreen,ply,timehold,timeeffect,red,green,blue,alpha,rangeactivate,range,key,keyoff,cicler,ciclerinterval,teleportsound,heartsound,heartsoundduration,breathsound,breathsoundduration)
	myfadescreen:SetRed( red )
	myfadescreen:SetGreen( green )
	myfadescreen:SetBlue( blue )
	myfadescreen:SetAlpha( alpha )

	myfadescreen:SetTimeHold( timehold )
	myfadescreen:SetTimeEffect( timeeffect )

	myfadescreen:SetActivateRange( rangeactivate )
	myfadescreen:SetRange( range )

	myfadescreen:SetSoundTeleport( teleportsound )
	myfadescreen:SetSoundHeart( heartsound )
	myfadescreen:SetSoundHeartDuration( heartsoundduration )
	myfadescreen:SetSoundBreath( breathsound )
	myfadescreen:SetSoundBreathDuration( breathsoundduration )

	myfadescreen:SetCiclerMode( cicler )
	myfadescreen:SetCiclerInterval( ciclerinterval )

	myfadescreen:BindingNumpads(ply:EntIndex(), key, keyoff)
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
                         
		local timehold = self:GetClientNumber("timehold")
		local timeeffect = self:GetClientNumber("timeeffect")
		local red = self:GetClientNumber("colorR")
		local green = self:GetClientNumber("colorG")
		local blue = self:GetClientNumber("colorB")
		local alpha = self:GetClientNumber("alpha")
		local rangeactivate = self:GetClientNumber("rangeactivate")
		local range = self:GetClientNumber("range")
		local cicler = self:GetClientNumber("cicler")
		local ciclerinterval = self:GetClientNumber("ciclerinterval")
		local teleportsound = self:GetClientNumber("teleportsound")
		local heartsound = self:GetClientNumber("heartsound")
		local heartsoundduration = self:GetClientNumber("heartsoundduration")
		local breathsound = self:GetClientNumber("breathsound")
		local breathsoundduration = self:GetClientNumber("breathsoundduration")
		local key = self:GetClientNumber("key")
		local keyoff = self:GetClientNumber("keyoff")

		if red < 0 || red > 255 then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Invalid red color (0 - 255)")--Color rojo invalido
			return
		end
		if green < 0 || green > 255 then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Invalid green color (0 - 255)")
			return
		end
		if blue < 0 || blue > 255 then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Invalid blue color (0 - 255)")
			return
		end
		if alpha < 0 || alpha > 255 then
			ply:PrintMessage(HUD_PRINTTALK, "Error: Invalid alpha color (0 - 255)")
			return
		end

		local myfadescreen = ents.Create("auto_fadescreen")
		myfadescreen:SetPos(trace.HitPos + Vector(0,0,12))
		myfadescreen:SetAngles(ply:GetAngles())

		makefadescreen(myfadescreen,ply,timehold,timeeffect,red,green,blue,alpha,rangeactivate,range,key,keyoff,cicler,ciclerinterval,teleportsound,heartsound,heartsoundduration,breathsound,breathsoundduration)

		myfadescreen:Spawn()
	    myfadescreen:Activate()

        self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("myfadescreen");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(myfadescreen);
		undo.SetCustomUndoText("Undone Fade Screen")
		undo.Finish();

                ply:AddCount( "FadeScreen", myfadescreen )
		ply:AddCleanup( "FadeScreen", myfadescreen )
		
		local index = ply:UniqueID()
		FadeScreen[ index ] 			= FadeScreen[ index ] or {}
		FadeScreen[ index ][1] 	= FadeScreen[ index ][1] or {}
		table.insert( FadeScreen[ index ][1], myfadescreen )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>>>>Encoded by TR@VIESO/Krinifes<<<<<<<<"})
	self:AddControl("Label", {Text = "============EFFECT COLOR==========="})--===========COLOR DE EFECTO==========
	self:AddControl("Slider", {Label = "Red:", min = 0, max = 255, Type = "Integer", Command = "Automatic_FadeScreen_colorR"})
	self:AddControl("Slider", {Label = "Green:", min = 0, max = 255, Type = "Integer", Command = "Automatic_FadeScreen_colorG"})
	self:AddControl("Slider", {Label = "Blue:", min = 0, max = 255, Type = "Integer", Command = "Automatic_FadeScreen_colorB"})
	self:AddControl("Slider", {Label = "Alpha:", min = 0, max = 255, Type = "Integer", Command = "Automatic_FadeScreen_alpha"})
	self:AddControl("Label", {Text = "===============OPTIONS=============="})
	self:AddControl("Slider", {Label = "Duration", min = 0, max = 60, Type = "Float", Command = "Automatic_FadeScreen_timeeffect"})
	self:AddControl("Slider", {Label = "Hold Time", min = 0, max = 60, Type = "Float", Command = "Automatic_FadeScreen_timehold"})
	self:AddControl("Label", {Text = "===========ACTIVATION MODE=========="})--=========MODO DE ACTIVACION========
	self:AddControl("Numpad", {Label = "Activate", Label2 = "Deactivate", Command = "Automatic_FadeScreen_key", Command2 = "Automatic_FadeScreen_keyoff", ButtonSize = 22})
	self:AddControl("CheckBox", {Label = "Activate by range (No Numpad)", Type = "Integer", Command = "Automatic_FadeScreen_rangeactivate"})--Activar por rango (No Numpad)
	self:AddControl("Slider", {Label = "Range", min = 0, max = 5000, Type = "Integer", Command = "Automatic_FadeScreen_range"})--Rango
	self:AddControl("Label", {Text = "============CICLER MODE============="})--============MODO CICLO=============
	self:AddControl("Label", {Text = "Cycle mode allows the effect to be repeated infinitely many times while the player is within range or the effect is not disabled by numpad, the time interval between repetitions can be established."})--El modo ciclo permite al efecto repetirse infinita cantidad de veces mientras el jugador este dentro del rango de alcance o el efecto no se desactive por numpad, se puede establecer el intervalo de tiempo entre repeticiones
	self:AddControl("Label", {Text = "WARNING: In case you want to visualize the effect only once, the cycle mode must be deactivated."})--ADVERTENCIA: En caso de querer visualizar el efecto solo una vez, el modo ciclo debe ser desactivado
	self:AddControl("CheckBox", {Label = "Activate cicler mode", Type = "Integer", Command = "Automatic_FadeScreen_cicler"})--Activar modo ciclo
	self:AddControl("Slider", {Label = "#Tool.Automatic_FadeScreen.ciclerinterval", min = 0, max = 60, Type = "Float", Command = "Automatic_FadeScreen_ciclerinterval", Help = true})--Intervalo entre repeticiones
	self:AddControl("Label", {Text = "===============SOUNDS==============="})--===============SONIDOS===============
	self:AddControl("CheckBox", {Label = "Teleportation", Type = "Integer", Command = "Automatic_FadeScreen_teleportsound"})--Teletransportacion
	self:AddControl("CheckBox", {Label = "Heartbeats", Type = "Integer", Command = "Automatic_FadeScreen_heartsound"})--Latidos
	self:AddControl("Slider", {Label = "Heartbeats Duration", min = 0, max = 60, Type = "Float", Command = "Automatic_FadeScreen_heartsoundduration"})--Duracion de los latidos
	self:AddControl("CheckBox", {Label = "Breathing", Type = "Integer", Command = "Automatic_FadeScreen_breathsound"})--Respiracion
	self:AddControl("Slider", {Label = "Breathing Duration", min = 0, max = 60, Type = "Float", Command = "Automatic_FadeScreen_breathsoundduration"})--Duracion de la respiracion
end