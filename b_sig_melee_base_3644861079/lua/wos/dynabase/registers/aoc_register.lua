
wOS.DynaBase:RegisterSource({
    Name = "Age of Chivalry Extension",
    Type =  WOS_DYNABASE.EXTENSION,
    Shared = "models/player/wiltos/anim_extension_aoc.mdl",
})

hook.Add( "PreLoadAnimations", "wOS.DynaBase.MountAOC", function( gender )
    if gender != WOS_DYNABASE.SHARED then return end
    IncludeModel( "models/player/wiltos/anim_extension_aoc.mdl" )
end )