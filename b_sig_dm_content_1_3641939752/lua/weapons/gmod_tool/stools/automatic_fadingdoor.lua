--Source Code by TR@VIESO/Krinifes
TOOL.Category = "Travieso Tools"
TOOL.Name = "Fading Door"
TOOL.Command = nil
TOOL.ConfigName = ""

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

// ConVars

TOOL.ClientConVar["Key"] = "5"
TOOL.ClientConVar["Inversed"] = "0"
TOOL.ClientConVar["heatwave"] = "1"
TOOL.ClientConVar["alwayssolid"] = "0"
TOOL.ClientConVar["NoCollideCombine"] = "0"
TOOL.ClientConVar["NoCollideGrenades"] = "0"
TOOL.ClientConVar["NoCollideCombineGrenades"] = "0"

NewConVar("Automatic_FadingDoor_class1", "")
NewConVar("Automatic_FadingDoor_class2", "")
NewConVar("Automatic_FadingDoor_class3", "")
NewConVar("Automatic_FadingDoor_class4", "")
NewConVar("Automatic_FadingDoor_class5", "")
NewConVar("Automatic_FadingDoor_class6", "")
NewConVar("Automatic_FadingDoor_class7", "")
NewConVar("Automatic_FadingDoor_class8", "")
NewConVar("Automatic_FadingDoor_class9", "")
NewConVar("Automatic_FadingDoor_class10", "")

if (CLIENT) then
	language.Add("Tool.Automatic_FadingDoor.name", "Fading Door")
	language.Add("Tool.Automatic_FadingDoor.desc", "Create translucent doors that allow passage.")--Crea puertas translucidas que permiten el paso
	language.Add("Tool.Automatic_FadingDoor.0", "Click on an entity to convert it.")--Haz Click en una entidad para convertirla
	
	language.Add("Undone_Automatic_FadingDoor", "Undone Fading Door")
end

cleanup.Register( "myfadindoor" )

if SERVER then
        local FadingDoor = {}
	
	local function Save( save )
	
		saverestore.WriteTable( FadingDoor, save )
		
	end
	
	local function Restore( restore )
	
		FadingDoor = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "FadingDoor", Save )
	saverestore.AddRestoreHook( "FadingDoor", Restore )

function makefadingdoor(ply, Key, myfadingdoor, EntityT, combinenocollide, grenadescombinenocollide, grenadesnocollide, class1, class2, class3, class4, class5, class6, class7, class8, class9, class10, Inverse, heatwave, alwayssolid)
	myfadingdoor:SetNoCollideCombines( combinenocollide )
	myfadingdoor:SetNoCollideCombineGrenades( grenadescombinenocollide )
	myfadingdoor:SetNoCollideGrenades( grenadesnocollide )
	myfadingdoor:SetNoCollideClass1( class1 )
	myfadingdoor:SetNoCollideClass2( class2 )
	myfadingdoor:SetNoCollideClass3( class3 )
	myfadingdoor:SetNoCollideClass4( class4 )
	myfadingdoor:SetNoCollideClass5( class5 )
	myfadingdoor:SetNoCollideClass6( class6 )
	myfadingdoor:SetNoCollideClass7( class7 )
	myfadingdoor:SetNoCollideClass8( class8 )
	myfadingdoor:SetNoCollideClass9( class9 )
	myfadingdoor:SetNoCollideClass10( class10 )
	myfadingdoor:SetInverse( Inverse )
	myfadingdoor:SetOnHeatwave( heatwave )
	myfadingdoor:SetAlwaysSolid( alwayssolid )
	myfadingdoor:Activate()
	myfadingdoor:BindingNumpads(ply:EntIndex(), Key)
end

function TOOL:Message(Text)
	if SERVER then
		self:GetOwner():SendLua("GAMEMODE:AddNotify('"..Text.."', NOTIFY_GENERIC, 10)")
		self:GetOwner():SendLua("surface.PlaySound('ambient/water/drip"..math.random(1, 4)..".wav')")
	end
end

function TOOL:LeftClick(Trace)
	if Trace.Entity then
		if !Trace.Entity:IsValid() or Trace.Entity:IsPlayer() or Trace.HitWorld or Trace.Entity:IsNPC() then
			return false
		end
		local Entity = Trace.Entity
		if Entity.FadingDoor then
			self:Message("This entity is already a Fading Door.")--Esta entidad ya es una Fading Door
			return false
		end
		
	end
	
	if(CLIENT) then
		return true
	end

	if(!SERVER) then return false end
	
	local ply = self:GetOwner()
	local EntityT = Trace.Entity
	local Key = self:GetClientNumber("Key")
	local Inverse = self:GetClientNumber("Inversed")
	local heatwave = self:GetClientNumber("heatwave")
	local alwayssolid = self:GetClientNumber("alwayssolid")
	local combinenocollide = self:GetClientNumber("NoCollideCombine")
	local grenadescombinenocollide = self:GetClientNumber("NoCollideCombineGrenades")
	local grenadesnocollide = self:GetClientNumber("NoCollideGrenades")
	local class1 = tblClientCMDs["Automatic_FadingDoor_class1"]:GetString()
	local class2 = tblClientCMDs["Automatic_FadingDoor_class2"]:GetString()
	local class3 = tblClientCMDs["Automatic_FadingDoor_class3"]:GetString()
	local class4 = tblClientCMDs["Automatic_FadingDoor_class4"]:GetString()
	local class5 = tblClientCMDs["Automatic_FadingDoor_class5"]:GetString()
	local class6 = tblClientCMDs["Automatic_FadingDoor_class6"]:GetString()
	local class7 = tblClientCMDs["Automatic_FadingDoor_class7"]:GetString()
	local class8 = tblClientCMDs["Automatic_FadingDoor_class8"]:GetString()
	local class9 = tblClientCMDs["Automatic_FadingDoor_class9"]:GetString()
	local class10 = tblClientCMDs["Automatic_FadingDoor_class10"]:GetString()

	local myfadingdoor = ents.Create("sent_fadingdoor")
	myfadingdoor:SetPos(Trace.HitPos)
	myfadingdoor:SetAngles(ply:GetAngles())
	myfadingdoor:SetEntityFading( EntityT )
	myfadingdoor:Spawn()
	
	makefadingdoor(ply, Key, myfadingdoor, EntityT, combinenocollide, grenadescombinenocollide, grenadesnocollide, class1, class2, class3, class4, class5, class6, class7, class8, class9, class10, Inverse, heatwave, alwayssolid)

	self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)
	
	undo.Create("myfadingdoor")
	undo.AddEntity(myfadingdoor)
	undo.SetPlayer(ply)
	undo.SetCustomUndoText("Undone Fading Door")
	undo.Finish();

	ply:AddCount( "FadingDoor", myfadingdoor )
	ply:AddCleanup( "FadingDoor", myfadingdoormyfadingdoor )
		
	local index = ply:UniqueID()
	FadingDoor[ index ] 			= FadingDoor[ index ] or {}
	FadingDoor[ index ][1] 	= FadingDoor[ index ][1] or {}
	table.insert( FadingDoor[ index ][1], myfadingdoor )
	
	self:Message("The Fading Door has been created.")--La Fading Door a sido creada
	return true
end
end

function TOOL.BuildCPanel(Panel)
	Panel:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	Panel:AddControl("CheckBox", {Label = "Invert (starts active)", Command = "Automatic_FadingDoor_Inversed"})--Invertir (comienza activo)
	Panel:AddControl("CheckBox", {Label = "Show wave effect", Command = "Automatic_FadingDoor_heatwave"})--Mostrar efecto de olas
	Panel:AddControl("CheckBox", {Label = "Solid always", Command = "Automatic_FadingDoor_alwayssolid"})--Solido siempre

	Panel:AddControl("Label", {Text = "=====COLLISION OPTIONS====="})--==========OPCIONES DE COLICIONES==========

	Panel:AddControl("Label", {Text = "Give way to grenades and objects:"})--Dar paso a granadas y objetos

	Panel:AddControl("CheckBox", {Label = "Give way to combine stuff (grenades/objects)", Command = "Automatic_FadingDoor_NoCollideCombineGrenades"})--Dar paso a granadas y objetos combine
	Panel:AddControl("CheckBox", {Label = "Give way to human/alien grenades", Command = "Automatic_FadingDoor_NoCollideGrenades"})--Dar paso a granadas humanas/aliens

	Panel:AddControl("Label", {Text = "Collisions with NPCs:"})--Colisiones con NPCs:

	Panel:AddControl("CheckBox", {Label = "Give way to combine units", Command = "Automatic_FadingDoor_NoCollideCombine"})--Dar paso a las unidades combine

	Panel:AddControl("Label", {Text = "Give way to the following specific classes of NPCs:"})--Dar paso a las siguientes clases especificas de NPCs
	Panel:AddControl("TextBox", {Label = "NPC Class 1", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class1"})
	Panel:AddControl("TextBox", {Label = "NPC Class 2", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class2"})
	Panel:AddControl("TextBox", {Label = "NPC Class 3", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class3"})
	Panel:AddControl("TextBox", {Label = "NPC Class 4", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class4"})
	Panel:AddControl("TextBox", {Label = "NPC Class 5", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class5"})
	Panel:AddControl("TextBox", {Label = "NPC Class 6", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class6"})
	Panel:AddControl("TextBox", {Label = "NPC Class 7", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class7"})
	Panel:AddControl("TextBox", {Label = "NPC Class 8", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class8"})
	Panel:AddControl("TextBox", {Label = "NPC Class 9", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class9"})
	Panel:AddControl("TextBox", {Label = "NPC Class 10", MaxLength = 30, WaitForEnter = false, Command = "Automatic_FadingDoor_class10"})

	Panel:AddControl("Numpad", {Label = "Actuate", ButtonSize = "22", Command = "Automatic_FadingDoor_Key"})--Accionar
end