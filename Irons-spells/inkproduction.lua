-- by not__Silver

f = require("functions")

spouts = {peripheral.find("create:spout")}
tanks = {peripheral.find("createpropulsion:platinum_fluid_tank_block_entity")}
cauldrons = {peripheral.find("irons_spellbooks:alchemist_cauldron")}
basin = peripheral.find("create:basin")
storage = peripheral.find("sophisticatedstorage:controller")
input = peripheral.find("minecraft:chest")

uspouts = {}
utanks = {}
ucauldrons = {}

for _,spout in ipairs(spouts) do table.insert(uspouts,peripheral.getName(spout)) end
for _,tank in ipairs(tanks) do table.insert(utanks,peripheral.getName(tank)) end
for _,cauldron in ipairs(cauldrons) do table.insert(ucauldrons,peripheral.getName(cauldron)) end

table.sort(uspouts,f.numsort)
table.sort(utanks,f.numsort)
table.sort(ucauldrons,f.numsort)

req = {}

itemList = {    
    "minecraft:ink_sac",
    "irons_spellbooks:arcane_essence",
    "minecraft:copper_ingot",
    "minecraft:iron_ingot",
    "minecraft:gold_ingot",
    "minecraft:amethyst_shard"
}

basinList = {    
    "minecraft:ink_sac",
    "irons_spellbooks:arcane_essence"
}
cauldronList = {
    "",
    "minecraft:copper_ingot",
    "minecraft:iron_ingot",
    "minecraft:gold_ingot",
    "minecraft:amethyst_shard"
}

inkList = {
    "irons_spellbooks:common_ink",
    "irons_spellbooks:uncommon_ink",
    "irons_spellbooks:rare_ink",
    "irons_spellbooks:epic_ink",
    "irons_spellbooks:legendary_ink"
} 


function CIIS()
    local stored = {}
    for _,val in ipairs(storage.list()) do
        if stored[val.name] then
            stored[val.name] = stored[val.name] + val.count
        else
            stored[val.name] = val.count
        end
    end
    for _,item in pairs(itemList) do
        if stored[item] then
            req[item] = math.max(0, 1536 - (stored[item] or 0))
        else
            req[item] = 1536
        end
    end
end


function mIAL(setNum)
    for slot=1,storage.size() do
        if setNum == 1 then
            local det = storage.getItemDetail(slot)
            if det and det.name == basinList[1] or det and det.name == basinList[2] then 
                storage.pushItems(peripheral.getName(basin),slot,64)
            end
        else
            local det = storage.getItemDetail(slot)
            if det and det.name == cauldronList[setNum] then
                storage.pushItems(ucauldrons[setNum-1],slot,64)
            end
        end
    end
end


function IFC()
    for slot=1,input.size() do
        for item,amt in pairs(req) do
            local d = input.getItemDetail(slot)
            if d and d.name == item then
                sent = input.pushItems(peripheral.getName(storage),slot,amt)
                req[item] = req[item]-sent
            end
        end
    end
end


function fromCauldron(id)
    if id<2 then holder = peripheral.getName(basin) else holder = ucauldrons[id-1] end
    peripheral.call(holder, "pushFluid" ,utanks[id],9999,inkList[id])
end

function fromTank(id)
    if id>4 then holder = utanks[id] else holder = ucauldrons[id] end
    peripheral.call(utanks[id], "pushFluid" ,holder,9999,inkList[id])
    peripheral.call(utanks[id], "pushFluid" ,uspouts[id],9999,inkList[id])
end

parallel.waitForAll(
    function() while true do CIIS() IFC() sleep(0.1) end end,
    function() while true do for i=1,5 do mIAL(i) end sleep(0.1) end end,

    function() while true do for i=1,5 do fromCauldron(i) end sleep(0.1) end end,
    function() while true do for i=1,5 do fromTank(i) end sleep(0.1) end end
)
 