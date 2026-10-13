function EFFECT:Init(data)
	local pos = data:GetOrigin()
	local ang = data:GetAngles()
	local norm = data:GetNormal()

	ang:RotateAroundAxis( ang:Up() , 180 )

	local maxbound = Vector(3, 3, 3)
	local minbound = maxbound * -1
	for i= 1, 3 do
		local dir = ( norm * 2 + VectorRand() )
		dir:Normalize()

		local ent = ClientsideModel( string.format("models/aoc_weapons_gibs/spear1_w_gib%i.mdl" , i ) , RENDERGROUP_OPAQUE)
		if ent:IsValid() then
			ent:SetPos( pos + VectorRand() + norm )
			ent:SetAngles( ang )
			ent:PhysicsInitBox(minbound, maxbound)
			ent:SetCollisionBounds(minbound, maxbound)
			ent:SetCollisionGroup(COLLISION_GROUP_INTERACTIVE_DEBRIS)

			local phys = ent:GetPhysicsObject()

			if phys:IsValid() then
				phys:ApplyForceCenter( dir * phys:GetMass() )
				phys:SetMaterial("default_silent")
			end

			SafeRemoveEntityDelayed(ent, math.Rand(6, 10))
		end
	end
end

function EFFECT:Think()
	return false
end

function EFFECT:Render()
end
