local log = dofile_once("mods/SmithingRework/logger.lua")
dofile_once("data/scripts/gun/procedural/gun_action_utils.lua")

log.debug("Convert")

local entity_id    = GetUpdatedEntityID()
local pos_x, pos_y = EntityGetTransform( entity_id )

-- convert items
local smith_converted = false

local spell_id
local card = nil
local wand_1 = nil
local wand_2 = nil

for _,id in pairs(EntityGetInRadiusWithTag(pos_x, pos_y, 70, "smithing_recipe")) do

    if EntityGetRootEntity(id) == id then
        if card == nil and EntityHasTag(id, "card_action") then
            local cmp = EntityGetFirstComponent(id, "ItemActionComponent")
            if cmp then
                card = id
                spell_id = ComponentGetValue2(cmp, "action_id")
                log.debug(spell_id)
            end
        end

        if (wand_1 == nil or wand_2 == nil) and EntityHasTag(id, "wand") then

            if wand_1 ~= nil
            then wand_2 = EntityGetRootEntity(id) log.debug("wand1 : " .. id)
            else wand_1 = EntityGetRootEntity(id) log.debug("wand2 : " .. id)
            end
        end
    end

        -- go time
    if card ~= nil and wand_1 ~= nil and wand_2 ~= nil then

        log.debug("Lady and gentleman, we got him!")

        local x, y = EntityGetTransform( entity_id )
        SetRandomSeed(x, y)

        local wand_num = Random(1, 2)

        local rSpell = Random(1, 4)
        local random_spell = (rSpell == 1)
        if wand_num == 1 then

            if random_spell then AddGunActionPermanent(wand_1, GetRandomAction(x, y, 5, 666)) end
            AddGunActionPermanent(wand_1, spell_id)

            EntityKill(wand_2)
        else

            if random_spell then AddGunActionPermanent(wand_2, GetRandomAction(x, y, 5, 666)) end
            AddGunActionPermanent(wand_2, spell_id)

            EntityKill(wand_1)
        end

        EntityKill(card)
        EntityLoad("data/entities/projectiles/explosion.xml", x, y - 10)
        smith_converted = true

    end
end

if smith_converted then
	GameTriggerMusicFadeOutAndDequeueAll( 3.0 )
	GameTriggerMusicEvent( "music/oneshot/dark_01", true, pos_x, pos_y )
end