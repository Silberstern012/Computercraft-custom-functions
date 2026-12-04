-- by not__Silver

f = require("functions")

spouts = {peripheral.find("create:spout")}
tanks = {peripheral.find{"advancedFluidTank"}}
cauldrons = {peripheral.find("irons_spellbooks:alchemist_cauldron")}
basin = peripheral.find("create:basin")
storage = peripheral.find("sophisticatedstorage:controller")
input = peripheral.find("chest")

table.sort(spouts,f.numsort)
table.sort(tanks,f.numsort)
table.sort(cauldrons,f.numsort)


function CIIS()
    local stored = {}
    for _,val in ipairs(storage.list()) do
        stored[val.name] = stored[val.name] + val.count
    end
    print(stored["minecraft:repeater"])
end

