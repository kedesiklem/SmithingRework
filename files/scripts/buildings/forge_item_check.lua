local MODID = "SmithingRework"

local log = dofile_once("mods/SmithingRework/logger.lua")
log.debug("Check")

local entity_id    = GetUpdatedEntityID()
local pos_x, pos_y = EntityGetTransform( entity_id )

local spell_on_anvil
local num_wand_on_anvil

local radius = 40

-- get all items on the anvil
num_wand_on_anvil = 0
spell_on_anvil = false

local cards = EntityGetInRadiusWithTag(pos_x,pos_y,radius,"card_action")
for _, card in pairs(cards) do
    if card == EntityGetRootEntity(card) then
        EntityAddTag(EntityGetRootEntity(card), "smithing_recipe")
        spell_on_anvil = true
    end
end

local wands = EntityGetInRadiusWithTag(pos_x,pos_y,radius,"wand")
for _, wand in pairs(wands) do
    if wand == EntityGetRootEntity(wand) then
        EntityAddTag(EntityGetRootEntity(wand), "smithing_recipe")
        num_wand_on_anvil = num_wand_on_anvil + 1
    end
end

if spell_on_anvil and num_wand_on_anvil == 2 then
    EntityLoad("mods/"..MODID.."/files/entities/buildings/forge_item_convert.xml", pos_x, pos_y)
    GamePlaySound( "data/audio/Desktop/projectiles.snd", "projectiles/magic/create", pos_x, pos_y )
    return
end