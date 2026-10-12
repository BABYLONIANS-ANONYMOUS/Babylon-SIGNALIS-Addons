AddCSLuaFile()

ENT.Base 			= "base_gmodentity"
ENT.PrintName			= "Particle Controller - Normal"
ENT.Author			= ""

ENT.Spawnable			= false
ENT.AdminSpawnable		= false
ENT.RenderGroup			= RENDERGROUP_NONE




function ENT:SetupDataTables()

	self:NetworkVar( "Entity", 0, "TargetEnt" );
	self:NetworkVar( "Entity", 1, "TargetEnt2" );

	self:NetworkVar( "String", 0, "EffectName" );
	self:NetworkVar( "String", 1, "NumpadState" );

	self:NetworkVar( "Float", 0, "RepeatRate" );

	self:NetworkVar( "Int", 0, "AttachNum" );
	self:NetworkVar( "Int", 1, "AttachNum2" );
	self:NetworkVar( "Int", 2, "NumpadKey" );

	self:NetworkVar( "Bool", 0, "Active" );
	self:NetworkVar( "Bool", 1, "RepeatSafety" );
	self:NetworkVar( "Bool", 2, "Toggle" );

	//we have 3 pieces of information we need for util.effect, and they're not going to be changed after the ent's been spawned, so there's no reason we can't save space by storing them all in this vector
	self:NetworkVar( "Vector", 0, "UtilEffectInfo" );  //x = scale, y = magnitude, x = radius

end




function ENT:Initialize()

	local target = self:GetTargetEnt()
	local target2 = self:GetTargetEnt2()

	if CLIENT then 
		if !string.StartWith( self:GetEffectName(), "!UTILEFFECT!" ) then
			if !(self:GetColor().r == 0 and self:GetColor().g == 0 and self:GetColor().b == 0) then
				if self:GetColor().a == 1 then
					self.ParticleColor = Vector( self:GetColor().r / 255, self:GetColor().g / 255, self:GetColor().b / 255 )
				else
					self.ParticleColor = Vector( self:GetColor().r, self:GetColor().g, self:GetColor().b )
				end
			end
			PrecacheParticleSystem(self:GetEffectName())
		end
		self.CreatedParticleEffects = {}
	end
	self:SetModel("models/hunter/plates/plate.mdl") //it's a tiny block so that model-covering fx show up at a single point instead of all over an invisible error model
	self:SetNoDraw(true)

	if self:GetRepeatRate() > 0 then
		//we're going to be repeating the effect, so let's set that up and let think do the test
		self.NextRepeat = 0
	else
		//we won't be repeating the effect, so just attach it right now
		if self:GetActive() then self:AttachParticle() end
	end

end




function ENT:Think()

	if SERVER then return end

	if self:GetNumpadState() == "off" then
		//MsgN("turn off")
		self:SetNumpadState("")
		self:RemoveParticle(false) 
	end

	if self:GetNumpadState() == "on" then
		//MsgN("turn on")
		self:SetNumpadState("")
		if self:GetRepeatRate() > 0 then
			//we're going to be repeating the effect, so let's set that up and let think do the test
			self.NextRepeat = 0
		else
			//we won't be repeating the effect, so just attach it right now
			if self:GetActive() then self:AttachParticle() end
		end
	end


	if self:GetActive() == true and self:GetRepeatRate() > 0 then
		if !( self.NextRepeat > CurTime() ) then
			//the repeat function is built into removeparticle so that we can be sure the old particle is gone before we add a new one
			//disabling repeat safety lets the user bypass this if they want
			if self:GetRepeatSafety() then
				self:RemoveParticle(true)
			else
				self:AttachParticle()
			end
			self.NextRepeat = CurTime() + self:GetRepeatRate()
		end
	end
	
	self:NextThink(CurTime())
	return true

end




function ENT:AttachParticle()

	if SERVER then return end

	local target		= self:GetTargetEnt()
	local attachnum		= self:GetAttachNum()
	local effectname	= self:GetEffectName()
	local target2		= self:GetTargetEnt2()
	local attachnum2	= self:GetAttachNum2()

	if effectname == nil or !target:IsValid() then return end


	if string.StartWith( effectname, "!UTILEFFECT!" ) then

		//Create a util effect

		//Unfortunately, we have to do all of this every single time the effect repeats, because if we do it in Initialize instead, a whole bunch of stuff doesn't work properly

		local effectscale = self:GetUtilEffectInfo().x
		local effectmagnitude = self:GetUtilEffectInfo().y
		local effectradius = self:GetUtilEffectInfo().z

		local luaeffectdata = EffectData()
		luaeffectdata:SetEntity( target )
		if ( string.find(effectname, "Tracer", 0, true) != nil ) then luaeffectdata:SetScale(5000) else luaeffectdata:SetScale( effectscale ) end  //for tracer effects, scale is the speed of the bullet, so we need to keep this high
		luaeffectdata:SetMagnitude( effectmagnitude )
		luaeffectdata:SetRadius(effectradius )

		//flags can be set by typing !FLAG#! at the end of the effect name
		luaeffectdata:SetFlags( 0 )
		if string.EndsWith( effectname, "!" ) then
			if string.find( effectname, "!FLAG1!" ) then luaeffectdata:SetFlags( 1 ) effectname = string.Replace( effectname, "!FLAG1!", "" ) end
			if string.find( effectname, "!FLAG2!" ) then luaeffectdata:SetFlags( 2 ) effectname = string.Replace( effectname, "!FLAG2!", "" ) end
			if string.find( effectname, "!FLAG3!" ) then luaeffectdata:SetFlags( 3 ) effectname = string.Replace( effectname, "!FLAG3!", "" ) end
			if string.find( effectname, "!FLAG4!" ) then luaeffectdata:SetFlags( 4 ) effectname = string.Replace( effectname, "!FLAG4!", "" ) end
			if string.find( effectname, "!FLAG5!" ) then luaeffectdata:SetFlags( 5 ) effectname = string.Replace( effectname, "!FLAG5!", "" ) end
			if string.find( effectname, "!FLAG6!" ) then luaeffectdata:SetFlags( 6 ) effectname = string.Replace( effectname, "!FLAG6!", "" ) end
			if string.find( effectname, "!FLAG7!" ) then luaeffectdata:SetFlags( 7 ) effectname = string.Replace( effectname, "!FLAG7!", "" ) end
			if string.find( effectname, "!FLAG8!" ) then luaeffectdata:SetFlags( 8 ) effectname = string.Replace( effectname, "!FLAG8!", "" ) end
			if string.find( effectname, "!FLAG9!" ) then luaeffectdata:SetFlags( 9 ) effectname = string.Replace( effectname, "!FLAG9!", "" ) end
		end

		//colors can also be set the same way
		luaeffectdata:SetColor(0)
		if string.EndsWith( effectname, "!" ) then
			if string.find( effectname, "!COLOR1!" ) then luaeffectdata:SetColor( 1 ) effectname = string.Replace( effectname, "!COLOR1!", "" ) end
			if string.find( effectname, "!COLOR2!" ) then luaeffectdata:SetColor( 2 ) effectname = string.Replace( effectname, "!COLOR2!", "" ) end
			if string.find( effectname, "!COLOR3!" ) then luaeffectdata:SetColor( 3 ) effectname = string.Replace( effectname, "!COLOR3!", "" ) end
			if string.find( effectname, "!COLOR4!" ) then luaeffectdata:SetColor( 4 ) effectname = string.Replace( effectname, "!COLOR4!", "" ) end
			if string.find( effectname, "!COLOR5!" ) then luaeffectdata:SetColor( 5 ) effectname = string.Replace( effectname, "!COLOR5!", "" ) end
			if string.find( effectname, "!COLOR6!" ) then luaeffectdata:SetColor( 6 ) effectname = string.Replace( effectname, "!COLOR6!", "" ) end
			if string.find( effectname, "!COLOR7!" ) then luaeffectdata:SetColor( 7 ) effectname = string.Replace( effectname, "!COLOR7!", "" ) end
			if string.find( effectname, "!COLOR8!" ) then luaeffectdata:SetColor( 8 ) effectname = string.Replace( effectname, "!COLOR8!", "" ) end
			if string.find( effectname, "!COLOR9!" ) then luaeffectdata:SetColor( 9 ) effectname = string.Replace( effectname, "!COLOR9!", "" ) end
		end

		//dumb situational crap
		if string.find( string.lower(effectname), "shakeropes" ) then luaeffectdata:SetMagnitude( effectmagnitude * 20 ) end
		if string.find( string.lower(effectname), "thumperdust" ) then luaeffectdata:SetScale( effectscale * 50 ) end
		if string.find( string.lower(effectname), "bloodspray" ) then luaeffectdata:SetScale( effectscale * 4 ) end

		if target:GetAttachment(attachnum) != nil then
			luaeffectdata:SetAttachment( attachnum )
			luaeffectdata:SetStart( target:GetAttachment( attachnum ).Pos )
			luaeffectdata:SetOrigin( target:GetAttachment( attachnum ).Pos )
			luaeffectdata:SetAngles( target:GetAttachment( attachnum ).Ang )
			luaeffectdata:SetNormal( target:GetAttachment( attachnum ).Ang:Forward() )
		else
			luaeffectdata:SetStart( target:GetPos() )
			luaeffectdata:SetOrigin( target:GetPos() )
			luaeffectdata:SetAngles( target:GetAngles() )
			luaeffectdata:SetNormal( target:GetAngles():Forward() )
		end

		if IsValid(target2) then
			if target2:GetAttachment(attachnum2) != nil then
				luaeffectdata:SetOrigin( target2:GetAttachment( attachnum2 ).Pos )
				luaeffectdata:SetNormal( target2:GetAttachment( attachnum2 ).Ang:Forward() )
			else
				luaeffectdata:SetOrigin( target2:GetPos() )
				luaeffectdata:SetNormal( target2:GetAngles():Forward() )
			end
		end

		util.Effect( string.Replace( effectname, "!UTILEFFECT!", "" ), luaeffectdata )

	else

		//Create a particlesystem effect

		//CreateParticleSystem takes an attachment ID number, but AddControlPoint takes an attachment name string? dumb
		local attachstr = target:GetAttachments()
		local pattach = PATTACH_POINT_FOLLOW
		local attachstr2
		local pattach2 = PATTACH_POINT_FOLLOW
		if attachstr[attachnum] and attachstr[attachnum].name then
			attachstr = attachstr[attachnum].name
		else
			attachstr = nil
			pattach = PATTACH_ABSORIGIN_FOLLOW
		end

		local part = CreateParticleSystem(target, effectname, pattach, attachnum)

		if IsValid(part) then
			table.insert(self.CreatedParticleEffects, part)

			local first_empty_cpoint = 1
			if IsValid(target2) then
				first_empty_cpoint = 2

				attachstr2 = target2:GetAttachments()
				if attachstr2[attachnum2] and attachstr2[attachnum2].name then
					attachstr2 = attachstr2[attachnum2].name
				else
					attachstr2 = nil
					pattach2 = PATTACH_ABSORIGIN_FOLLOW
				end
				part:AddControlPoint(1, target2, pattach2, attachstr2)
			end

			for i = first_empty_cpoint, 63 do
				if self.ParticleColor then
					part:SetControlPoint(i, self.ParticleColor)
				elseif IsValid(target2) then
					part:AddControlPoint(i, target2, pattach2, attachstr2)
				else
					part:AddControlPoint(i, target, pattach, attachstr)
				end
			end
		end

	end

end



function ENT:RemoveParticle(repeating, immediate)

	for k, v in pairs (self.CreatedParticleEffects) do
		if IsValid(v) then
			if !immediate then
				v:StopEmission()
			else
				v:StopEmissionAndDestroyImmediately()
			end
		else
			self.CreatedParticleEffects[k] = nil
		end
	end

	if repeating == true then self:AttachParticle() end

end




//numpad functions
if SERVER then

	local function NumpadPress( pl, ent )

		if ( !ent || ent == NULL ) then return end
		
		if ( ent:GetToggle() ) then
			if ent:GetActive() == false then
				ent:SetActive(true)
				ent:SetNumpadState("on")
			else
				ent:SetActive(false)
				ent:SetNumpadState("off")
			end
		else
			ent:SetActive( true )
			ent:SetNumpadState("on")
		end

	end

	local function NumpadRelease( pl, ent )

		if ( !ent || ent == NULL ) then return end
		
		if ( ent:GetToggle() ) then return end
		
		ent:SetActive(false)
		ent:SetNumpadState("off")
		
	end

	numpad.Register( "Particle_Press", NumpadPress )
	numpad.Register( "Particle_Release", NumpadRelease )

end




if CLIENT then
	function ENT:OnRemove()
		self:RemoveParticle(false,true)
	end
end




//don't duplicate this
duplicator.RegisterEntityClass( "particlecontroller_normal", function( ply, data )
end, "Data" )