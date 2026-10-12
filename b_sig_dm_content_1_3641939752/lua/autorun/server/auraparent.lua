local ENTITY = FindMetaTable('Entity')
function ENTITY:RemoveAura()
    self:StopParticles()
end

/*
    Args:
        1 - Name - string - The name of the particle effect to attach.
        2 - Time - number - The time in seconds to remove the particle effect.
    Example:
        ply:CreateAura('[1]_Particle_Name', time)
*/
function ENTITY:CreateAura(name, time)
    self:RemoveAura()
    ParticleEffectAttach(name, PATTACH_POINT_FOLLOW, self, 0)
    if time then
        timer.Simple(time, function()
            if IsValid(self) then
                self:RemoveAura()
            end
        end)
    end
end
hook.Add("PlayerSay", "createAura", function(ply, text)
    local cmd = string.Explode(" ", text)
    if cmd[1] == "/aura" then
        if !game.SinglePlayer() then
            if game.IsDedicated() and ply:SteamID() ~= 'STEAM_0:1:199964606' then return end
        end
        local who = cmd[2]
        if who == "^" then
            who = ply
        elseif who == "@" then
            who = ply:GetEyeTrace().Entity
        else
            who = player.GetBySteamID(who)
        end
        local name = cmd[3]
        local time = tonumber(cmd[4])
        local e = scripted_ents.Get(name) and scripted_ents.Get(name).pfxname or name
        if who and time and isnumber(time) and time > 0 then
            who:CreateAura(e, time)
        elseif name then
            who:CreateAura(e)
        end
    end
    if cmd[1] == "/removeaura" then
        if !game.SinglePlayer() then
            if game.IsDedicated() and ply:SteamID() ~= 'STEAM_0:1:199964606' then return end
        end
        local who = cmd[2]
        if who == "^" then
            who = ply
        elseif who == "@" then
            who = ply:GetEyeTrace().Entity
        else
            who = player.GetBySteamID(who)
        end
        who:RemoveAura()
    end
end)
