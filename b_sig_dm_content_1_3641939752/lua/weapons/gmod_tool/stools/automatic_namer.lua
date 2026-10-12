--Source Code by TR@VIESO/Krinifes
TOOL.Category		= "Travieso Tools"
TOOL.Name			= "#Automatic Namer"
TOOL.Command		= nil
TOOL.ConfigName		= nil

local tblClientCMDs = {}
local function NewConVar(name, strDef)
	tblClientCMDs[name] = CreateClientConVar(name, strDef || "", true, false)
end

NewConVar("Automatic_Namer_name", "")
TOOL.ClientConVar["hp"] = "100"

if ( CLIENT ) then

language.Add( "Tool.Automatic_Namer.name", "Automatic Namer Tool" )
language.Add( "Tool.Automatic_Namer.desc", "Point to an NPC to set its name and health automatically." )--Apunta a un NPC para establecer su nombre automaticamente
language.Add( "Tool.Automatic_Namer.0", "Write the name in the tool's menu." )--Escribe el nombre en el menu de la herramienta

end

if SERVER then

function TOOL:LeftClick(trace)
	if (CLIENT) then
		return true 
	end

	local ply = self:GetOwner()

	if IsValid(trace.Entity) && (trace.Entity:IsNPC() || trace.Entity:GetClass() == "prop_vehicle_apc") then
		local name = tblClientCMDs["Automatic_Namer_name"]:GetString()
		if trace.Entity:GetClass() == "prop_vehicle_apc" then
			for k,v in pairs(ents.FindInSphere(trace.HitPos,1000)) do
				if v:GetClass() == "npc_apcdriver" then
					v:SetName(name)
					v.vehicle = trace.Entity
					trace.Entity.driver = v
					ply:SendLua("GAMEMODE:AddNotify(\" The APC was named as " .. name .. "\", NOTIFY_HINT, 5);surface.PlaySound(\"buttons/button14.wav\")")
					break
				end
			end
			return true
		else
			trace.Entity:SetName(name)
			ply:SendLua("GAMEMODE:AddNotify(\" The " .. trace.Entity:GetClass() .. " was named as " .. name .. "\", NOTIFY_HINT, 5);surface.PlaySound(\"buttons/button14.wav\")")

			local newhp = self:GetClientNumber("hp", 100)/100
			newhp = trace.Entity:GetMaxHealth()*newhp
			self:GetOwner():PrintMessage( HUD_PRINTTALK, "That NPC now has " .. tostring(newhp) .. "/" .. trace.Entity:GetMaxHealth() .. " of his health" )
			trace.Entity:SetHealth(newhp)

			return true
		end
	else
		ply:SendLua("GAMEMODE:AddNotify(\" Invalid NPC \", NOTIFY_HINT, 5);surface.PlaySound(\"buttons/button10.wav\")")
	end
end 

function TOOL:RightClick( trace )
	--Codigo identificador de huesos para Dismemberment Mod
	if IsValid(trace.Entity) then
		//print("GetNPCState: ", trace.Entity:GetNPCState())
		//print("GetCurrentSchedule: ", trace.Entity:GetCurrentSchedule())
		//print("m_idealHeight: ", trace.Entity:GetInternalVariable("m_idealHeight")) // ONLY FOR STRIDERs
		//PrintTable(trace.Entity:GetSaveTable(true))
		//print(trace.Entity:GetActivity())
		//print("Distance: ", (self:GetOwner():GetPos()-trace.Entity:GetPos()):Length())
		//PrintTable(trace.Entity:GetTable().OnDieFunctions)
		//print("Entity Model: ",trace.Entity:GetModel())
		//print("SurfaceMaterial: ", trace.Entity:GetMaterialType())
		//print("Clase: ",  trace.Entity:GetClass())
		//print("Index: ", trace.Entity:EntIndex())
		//print("Owner: ", trace.Entity:GetOwner())
		//print("Name: ", trace.Entity:GetName())
		//print("IBC_GO_FADE - IBCChecked: ", trace.Entity:GetNWBool("IBC_GO_FADE",false), " - " ,trace.Entity:GetNWBool("IBCChecked",false))
		//print("IBC_isMapEntity: ", trace.Entity:GetNWBool("IBC_isMapEntity",false))
		/*for i = 0, trace.Entity:GetBoneCount()-1 do
			local a = trace.Entity:TranslateBoneToPhysBone(i)
			local phys = trace.Entity:GetPhysicsObjectNum( a )
			print("Number Bone: ", i)
			print("Number PhysObjCount: ", trace.Entity:TranslateBoneToPhysBone(i))
			print("Bone Name: ", trace.Entity:GetBoneName(i))
			print("Decapped: ", trace.Entity:GetNWBool("DecappedBone"..i,false))
			print("---------------------------------")
		end*/
		local a = 0
		for i=0,trace.Entity:GetPhysicsObjectCount()-1 do
			local bone = trace.Entity:TranslatePhysBoneToBone(i)
			local physobj = trace.Entity:GetPhysicsObjectNum(i)
			/*print("GetSurfaceArea: ", physobj:GetSurfaceArea())
			a = a + physobj:GetSurfaceArea()
			print("Number Bone: ", bone)
			print("Number PhysObjCount: ", trace.Entity:TranslateBoneToPhysBone(bone))
			print("Bone Name: ", trace.Entity:GetBoneName(bone))
			print("Decapped: ", trace.Entity:GetNWBool("Decapped"..i,false))*/

			/*print("Bone Parent: ", trace.Entity:GetBoneParent(bone))
			print("Bone Parent Name: ", trace.Entity:GetBoneName(trace.Entity:GetBoneParent(bone)))
			print("ChildBones table:")
			for k,v in pairs(trace.Entity:GetChildBones(bone)) do
				print("Child Bone Number: ", v)
				print("Child Bone Name: " , trace.Entity:GetBoneName(v))
				print("****")
			end*/
			//print("---------------------------------")
		end
		//print("GetSurfaceArea FINAL: ", a)
		if trace.Entity:IsNPC() then
	      self:GetOwner():PrintMessage( HUD_PRINTTALK, "The NPC has " .. trace.Entity:Health() .. "/" .. trace.Entity:GetMaxHealth() .. " health points." )
		end
		return true
	end
end

end

function TOOL:BuildCPanel()
	self:AddControl("Label", {Text = ">>>>>>Encoded by TR@VIESO/Krinifes<<<<<<"})
	self:AddControl("TextBox", {Label = "NPC name", MaxLength = 20, WaitForEnter = false, Type = "Float", Command = "Automatic_Namer_name"})
	self:AddControl("Slider", {Label = "Health (%)", min = 1, max = 1000, Type = "Integer", Command = "Automatic_Namer_hp"})	
end