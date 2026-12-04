-- by not__Silver

f = require("functions")

spouts = {peripheral.find("create:spout")}
tanks = {peripheral.find("advancedFluidTank")}
cauldrons = {peripheral.find("irons_spellbooks:alchemist_cauldron")}
basin = peripheral.find("create:basin")
storage = peripheral.find("sophisticatedstorage:controller")
input = peripheral.find("chest")

uspouts = {}
utanks = {}
ucauldrons = {}

for _,spout in ipairs(spouts) do table.insert(uspouts,peripheral.getName(spout)) end
for _,tank in ipairs(tanks) do table.insert(utanks,peripheral.getName(tank)) end
for _,cauldron in ipairs(cauldrons) do table.insert(ucauldrons,peripheral.getName(cauldron)) end

table.sort(uspouts,f.numsort)
table.sort(utanks,f.numsort)
table.sort(ucauldrons,f.numsort)


function CIIS()
    local stored = {}
    for _,val in ipairs(storage.list()) do
        stored[val.name] = stored[val.name] + val.count
    end
    print(stored["minecraft:repeater"])
end

