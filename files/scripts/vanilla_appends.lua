local MODID = "SmithingRework"

local T = dofile_once("mods/"..MODID.."/lib/nxml_tools.lua")

local forge_check = ModTextFileGetContent("data/scripts/buildings/forge_item_check.lua")
local forge_check_append = ModTextFileGetContent("mods/"..MODID.."/files/scripts/buildings/forge_item_check.lua")
forge_check = forge_check .. forge_check_append

ModTextFileSetContent("data/scripts/buildings/forge_item_check.lua", forge_check)

local forge_xml      = T.getXML("data/entities/buildings/forge_item_check.xml")
local forge_workshop = T.getXML("mods/"..MODID.."/files/entities/buildings/forge_workshop.xml")

local tags = forge_xml:get("tags")
forge_xml:set("tags", tags and tags..","..forge_workshop:get("tags") or forge_workshop:get("tags"))
for child in forge_workshop:each_child() do forge_xml:add_child(child) end

T.setXML("data/entities/buildings/forge_item_check.xml", forge_xml)
