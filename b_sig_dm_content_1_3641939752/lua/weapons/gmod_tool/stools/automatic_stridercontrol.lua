--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Strider Control"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_StriderControl_strider", "")
TOOL.ClientConVar["activate"] = "0"
TOOL.ClientConVar["desactivate"] = "0"
TOOL.ClientConVar["explode"] = "0"
TOOL.ClientConVar["counts"] = "0"
TOOL.ClientConVar["disablecrouch"] = "0"
TOOL.ClientConVar["time"] = "0"
TOOL.ClientConVar["mintime"] = "0"
TOOL.ClientConVar["maxtime"] = "1"

if ( CLIENT ) then
	language.Add( "Tool.Automatic_StriderControl.name", "Strider Control Tool" )
	language.Add( "Tool.Automatic_StriderControl.desc", "Crouch, stand and explode a strider when dying." )--Agacha, levanta y haz explotar una strider al morir
	language.Add( "Tool.Automatic_StriderControl.0", "Appoints the strider in the tool menu." )--Nombra a la strider en el menu de la herramienta.

	language.Add( "Tool.Automatic_StriderControl.time", "Static time" )--
	language.Add( "Tool.Automatic_StriderControl.time.help", "Static time to duck/get up")

	language.Add( "Tool.Automatic_StriderControl.mintime", "Min time" )
	language.Add( "Tool.Automatic_StriderControl.mintime.help", "Minimun time to duck/get up")

	language.Add( "Tool.Automatic_StriderControl.maxtime", "Max time" )--
	language.Add( "Tool.Automatic_StriderControl.maxtime.help", "Maximun time to duck/get up") ---Number of maximum mines per launches

	language.Add( "Tool.Automatic_StriderControl.counts", "Num Times" )--
	language.Add( "Tool.Automatic_StriderControl.counts.help", "Number of times (duck and get up)") ---Custom interval between mines
end

cleanup.Register( "mystridercontrol" )

if SERVER then
        local StriderControl = {}
	
	local function Save( save )
	
		saverestore.WriteTable( StriderControl, save )
		
	end
	
	local function Restore( restore )
	
		StriderControl = saverestore.ReadTable( restore )
		
	end
	
	saverestore.AddSaveHook( "StriderControl", Save )
	saverestore.AddRestoreHook( "StriderControl", Restore )

function makestridercontrol(ply,mystridercontrol,stridername,activate,desactivate,explode,counts,disablecrouch,time,mintime,maxtime)

	mystridercontrol:SetStrider( stridername )
	mystridercontrol:SetExplode( explode )
	mystridercontrol:SetCounts( counts )
	mystridercontrol:SetDisableCrouch( disablecrouch )
	mystridercontrol:SetTime( time )
	mystridercontrol:SetMinTime( mintime )
	mystridercontrol:SetMaxTime( maxtime )

	mystridercontrol:BindingNumpads(ply:EntIndex(), activate, desactivate)        
end


function TOOL:LeftClick(trace)
		if (!trace.HitWorld) then
			return false
		end

		if (CLIENT) then
			return true 
		end

		local ply = self:GetOwner()
		local time = self:GetClientNumber("time")
		local mintime = self:GetClientNumber("mintime")
        local maxtime = self:GetClientNumber("maxtime")
		
		if time == 0 then
		  	if mintime >= maxtime  then
		        ply:PrintMessage(HUD_PRINTTALK, "Error: The minimum time can not exceed or equal to the maximum time")--El tiempo minimo no puede exceder o igualar al tiempo maximo
				return
		  	end
	    end

        self.hitpos = trace.HitPos
        self.hitpos = hitpos             
                         
		local stridername = tblClientCMDs["Automatic_StriderControl_strider"]:GetString()
		local activate = self:GetClientNumber("activate")
		local desactivate = self:GetClientNumber("desactivate")
		local explode = self:GetClientNumber("explode")
		local counts = self:GetClientNumber("counts")
		local disablecrouch = self:GetClientNumber("disablecrouch")

		local mystridercontrol = ents.Create("stridercontrol")
		mystridercontrol:SetPos(trace.HitPos + Vector(0,0,12))
		mystridercontrol:SetAngles(ply:GetAngles())

		makestridercontrol(ply,mystridercontrol,stridername,activate,desactivate,explode,counts,disablecrouch,time,mintime,maxtime)

		mystridercontrol:Spawn()
	        mystridercontrol:Activate()

                self.Weapon:SetNextPrimaryFire(CurTime() + 0.8)

		undo.Create("mystridercontrol");
		undo.SetPlayer(self:GetOwner());
		undo.AddEntity(mystridercontrol);
		undo.SetCustomUndoText("Undone Strider Control")
		undo.Finish();

                ply:AddCount( "StriderControl", mystridercontrol )
		ply:AddCleanup( "StriderControl", mystridercontrol )
		
		local index = ply:UniqueID()
		StriderControl[ index ] 			= StriderControl[ index ] or {}
		StriderControl[ index ][1] 	= StriderControl[ index ][1] or {}
		table.insert( StriderControl[ index ][1], mystridercontrol )

                return true
end 
end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("TextBox", {Label = "Strider name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_StriderControl_strider"})
	self:AddControl("CheckBox", {Label = "Prohibit the strider from crouching", Type = "Integer", Command = "Automatic_StriderControl_disablecrouch"})--Prohibir al strider agacharse
	self:AddControl("CheckBox", {Label = "Explode when dying", Type = "Integer", Command = "Automatic_StriderControl_explode"})--Explotar al morir
	self:AddControl("Slider", {Label = "#Tool.Automatic_StriderControl.time", min = 0, max = 60, Type = "Integer", Command = "Automatic_StriderControl_time", Help = true})--Tiempo fijo para agacharse/levantarse
	self:AddControl("Slider", {Label = "#Tool.Automatic_StriderControl.mintime", min = 0, max = 60, Type = "Integer", Command = "Automatic_StriderControl_mintime", Help = true})--Tiempo minimo para agacharse/levantarse
	self:AddControl("Slider", {Label = "#Tool.Automatic_StriderControl.maxtime", min = 0, max = 60, Type = "Integer", Command = "Automatic_StriderControl_maxtime", Help = true})--Tiempo maximo para agacharse/levantarse
	self:AddControl("Slider", {Label = "#Tool.Automatic_StriderControl.counts", min = 0, max = 60, Type = "Integer", Command = "Automatic_StriderControl_counts", Help = true})--Cantidad de veces (agachar y levantar)
	self:AddControl("Numpad", {Label = "#Activate sequence", Label2 = "#Deactivate sequence", Command = "Automatic_StriderControl_activate", Command2 = "Automatic_StriderControl_desactivate", ButtonSize = 22})--Activar secuencia , Desactivar secuencia
end