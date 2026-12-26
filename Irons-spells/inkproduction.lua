-- by not__Silver

f = require("functions")

spouts = {peripheral.find("create:spout")}
tanks = {peripheral.find("createpropulsion:platinum_fluid_tank_block_entity")}
basins = {peripheral.find("create:basin")}
storage = peripheral.find("sophisticatedstorage:controller")
input = peripheral.find("minecraft:chest")

uspouts = {}
utanks = {}
ubasins = {}

for _,spout in ipairs(spouts) do table.insert(uspouts,peripheral.getName(spout)) end
for _,tank in ipairs(tanks) do table.insert(utanks,peripheral.getName(tank)) end
for _,basin in ipairs(basins) do table.insert(ubasins,peripheral.getName(basin)) end

table.sort(uspouts,f.numsort)
table.sort(utanks,f.numsort)
table.sort(ubasins,f.numsort)

req = {}

itemList = {    
    "minecraft:ink_sac",
    "irons_spellbooks:arcane_essence",
    "minecraft:copper_ingot",
    "minecraft:iron_ingot",
    "minecraft:gold_ingot",
    "minecraft:amethyst_shard",
    "create:experience_nugget"
}

mixList = {
    "minecraft:ink_sac",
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
        local det = storage.getItemDetail(slot)
        if det and det.name == mixList[setNum] then
            storage.pushItems(ubasins[setNum],slot,64)
            
        elseif det and det.name == "create:experience_nugget" and setNum > 2 then
            storage.pushItems(ubasins[setNum],slot,64)
        elseif det and det.name == "irons_spellbooks:arcane_essence" then
            storage.pushItems(ubasins[setNum],slot,64)            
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
    holder = ubasins[id]
    peripheral.call(holder, "pushFluid" ,utanks[id],9999,inkList[id])
end

function fromTank(id)
    if id>4 then holder = utanks[id] else holder = ubasins[id+1] end
    peripheral.call(utanks[id], "pushFluid" ,holder,9999,inkList[id])
    peripheral.call(utanks[id], "pushFluid" ,uspouts[id],9999,inkList[id])
end

parallel.waitForAll(
    function() while true do CIIS() IFC() sleep(0.1) end end,
    function() while true do for i=1,5 do mIAL(i) end sleep(0.1) end end,
    function() while true do mIAL(1) sleep(0.1) end end,
    function() while true do mIAL(2) sleep(0.1) end end,
    function() while true do mIAL(3) sleep(0.1) end end,
    function() while true do mIAL(4) sleep(0.1) end end,
    function() while true do mIAL(5) sleep(0.1) end end,


    function() while true do for i=1,5 do fromCauldron(i) end sleep(0.1) end end,
    function() while true do for i=1,5 do fromTank(i) end sleep(0.1) end end
)
 