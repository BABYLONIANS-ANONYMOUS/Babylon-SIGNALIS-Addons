local bb_compat = false

for _, v in ipairs(engine.GetAddons()) do
	if (v.wsid == "2848827351" or v.wsid == "3390072276") and v.mounted then
		bb_compat = true
		require("ragmod")
		break
	end
end




local cvar_flags = FCVAR_ARCHIVE + FCVAR_SERVER_CAN_EXECUTE
local cvarEnable = CreateConVar("hr_enable", "1", cvar_flags, "Enable Heavier Ragdolls.", 0, 1)
local cvarDampingLinear = CreateConVar("hr_damping_linear_multiplier", "0", cvar_flags, "Linear physics damping multiplier.")
local cvarDampingAngular = CreateConVar("hr_damping_angular_multiplier", "0", cvar_flags, "Angular physics damping multiplier.", -1000, 1000)
local cvarMassMultiplier = CreateConVar("hr_mass_multiplier", "2", cvar_flags, "How much to multiply mass by.", 0)
concommand.Add("hr_reset", function()
	cvarMassMultiplier:Revert()
	cvarDampingLinear:Revert()
	cvarDampingAngular:Revert()
end)

local isragdoll = {
	["prop_ragdoll"] = true
}
local ragdolls = {}
local defaults = {}
local finishedRagdolls = {}

local function RemoveHooks(condition)
	if condition != nil and condition then
		hook.Remove("Think", "HR_Update")
	else
		hook.Remove("OnEntityCreated", "HR_SetRagDamping")
		hook.Remove("EntityRemoved", "HR_OnEntRemove")
		hook.Remove("Think", "HR_Update")
	end
end
RemoveHooks() // For development purposes

local function Update()
	if !cvarEnable:GetBool() or table.IsEmpty(ragdolls) then 
		RemoveHooks(true)
	return end

	for _, v in ipairs(ragdolls) do
		if bb_compat and ragmod:IsRagmodRagdoll(v) then
			finishedRagdolls[v] = true
		continue end

		if !IsValid(v:GetPhysicsObject()) or finishedRagdolls[v] then continue end
		defaults[v:GetModel()] = defaults[v:GetModel()] or {}
		for i = 0, v:GetPhysicsObjectCount() - 1 do // Loop through physics objects of ragdoll
			local partphys = v:GetPhysicsObjectNum(i)
			defaults[v:GetModel()][1] = defaults[v:GetModel()][1] or {}
			defaults[v:GetModel()][2] = defaults[v:GetModel()][2] or {}
			defaults[v:GetModel()][3] = defaults[v:GetModel()][3] or {}
			defaults[v:GetModel()][1][i] = partphys:GetMass()
			defaults[v:GetModel()][2][i] = partphys:GetSpeedDamping()
			defaults[v:GetModel()][3][i] = partphys:GetRotDamping()
			partphys:SetDamping(partphys:GetSpeedDamping() * cvarDampingLinear:GetFloat(), partphys:GetRotDamping() * cvarDampingAngular:GetFloat())
			partphys:SetMass(partphys:GetMass() * cvarMassMultiplier:GetFloat())
		end
		finishedRagdolls[v] = true
	end
	if table.Count(finishedRagdolls) != #ragdolls then return end
	table.Empty(ragdolls)
	table.Empty(finishedRagdolls)
	RemoveHooks(true)
end

local function LoopThroughRagdolls(condition) // Loops once on cvar changes
	for i = 0, ents.GetCount(), 1 do
		if IsValid(Entity(i)) and isragdoll[Entity(i):GetClass()] and IsValid(Entity(i):GetPhysicsObject()) then
			local rag = Entity(i)

			if bb_compat and ragmod:IsRagmodRagdoll(rag) then continue end

			if defaults[rag:GetModel()] != nil then
				if condition == nil then
					for i = 0, rag:GetPhysicsObjectCount() - 1 do // Loop through physics objects of ragdoll
						local partphys = rag:GetPhysicsObjectNum(i)
						partphys:SetDamping(defaults[rag:GetModel()][2][i] * cvarDampingLinear:GetFloat(), defaults[rag:GetModel()][3][i] * cvarDampingAngular:GetFloat())
						partphys:SetMass(defaults[rag:GetModel()][1][i] * cvarMassMultiplier:GetFloat())
					end 
				elseif condition then
					for i = 0, rag:GetPhysicsObjectCount() - 1 do // Loop through physics objects of ragdoll
						local partphys = rag:GetPhysicsObjectNum(i)
						partphys:SetDamping(defaults[rag:GetModel()][2][i], defaults[rag:GetModel()][3][i])
						partphys:SetMass(defaults[rag:GetModel()][1][i])
					end
				end
			else
				print("Failed to apply changes to "..tostring(rag).." "..string.StripExtension(string.GetFileFromFilename(tostring(rag:GetModel())))..". Was the ragdoll spawned before the mod loaded?")
			end
		end
	end
end

local function OnEntCreate(ent)
	if !cvarEnable:GetBool() or !IsValid(ent) or !isragdoll[ent:GetClass()] then return end
	table.insert(ragdolls, ent)
	if hook.GetTable()["Think"]["HR_Update"] != nil then return end
	hook.Add("Think", "HR_Update", Update)
end

local function OnEntRemove(ent)
	if !cvarEnable:GetBool() or !IsValid(ent) or !isragdoll[ent:GetClass()] then return end
	table.RemoveByValue(ragdolls, ent)
end

local function AddHooks()
	if !cvarEnable:GetBool() then return end
	hook.Add("Think", "HR_Update", Update)
	hook.Add("OnEntityCreated", "HR_SetRagDamping", OnEntCreate)
	hook.Add("EntityRemoved", "HR_OnEntRemove", OnEntRemove)
end
AddHooks() // Startup

local function HRState(name, old, new)
	if name == "hr_enable" and new == "1" and (hook.GetTable()["Think"] == nil or hook.GetTable()["Think"]["HR_Update"] == nil) and (hook.GetTable()["OnEntityCreated"] == nil or hook.GetTable()["OnEntityCreated"]["HR_SetRagDamping"] == nil) then
		AddHooks()
		LoopThroughRagdolls()
	elseif name == "hr_enable" and new == "0" then
		RemoveHooks()
		LoopThroughRagdolls(true)
	elseif name == "hr_enable" and new != "1" and new != "0" then
		ErrorNoHalt("VALUE FOR hr_enable IS INVALID!\nMUST BE 1 OR 0!\n")
		if old == "1" then
			cvarEnable:Revert()
		elseif old == "0" then
			RunConsoleCommand("hr_enable", "0")
		end
	end

	if (name == "hr_mass_multiplier" or name == "hr_damping_linear_multiplier" or name == "hr_damping_angular_multiplier") and new != old then
		LoopThroughRagdolls()
	end
end

cvars.RemoveChangeCallback("hr_enable", "HR_EnableCVAR_Callback") // For development purposes
cvars.RemoveChangeCallback("hr_mass_multiplier", "HR_MassMulCVAR_Callback") // For development purposes
cvars.RemoveChangeCallback("hr_damping_linear_multiplier", "HR_LinearMulCVAR_Callback") // For development purposes
cvars.RemoveChangeCallback("hr_damping_angular_multiplier", "HR_AngularMulCVAR_Callback") // For development purposes

cvars.AddChangeCallback("hr_enable", HRState, "HR_EnableCVAR_Callback")
cvars.AddChangeCallback("hr_mass_multiplier", HRState, "HR_MassMulCVAR_Callback")
cvars.AddChangeCallback("hr_damping_linear_multiplier", HRState, "HR_LinearMulCVAR_Callback")
cvars.AddChangeCallback("hr_damping_angular_multiplier", HRState, "HR_AngularMulCVAR_Callback")