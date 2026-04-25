local MODID = "SmithingRework"

function OnModInit()
end

function OnPlayerSpawned( player_entity ) -- This runs when player entity has been created
end


function OnMagicNumbersAndWorldSeedInitialized() -- this is the last point where the Mod* API is available. after this materials.xml will be loaded.
end


-- This code runs when all mods' filesystems are registered

dofile_once("mods/"..MODID.."/files/scripts/vanilla_appends.lua")
