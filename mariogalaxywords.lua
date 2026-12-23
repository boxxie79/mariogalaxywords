local promise = require("libraries.promise")

if not net:isNetworkingAllowed() then
    logJson("§cNetworking needs to be turned on to use mariogalaxywords.lua")
    return
elseif not net:isLinkAllowed("https://raw.githubusercontent.com") then
    logJson("<link> §cneeds to be whitelisted to use mariogalaxywords.lua")
    return
end

local mariogalaxywords = {}

promise.awaitGet("https://raw.githubusercontent.com/boxxie79/mariogalaxywords/refs/heads/main/emojis.json"):thenString(function (data)
    mariogalaxywords = parseJson(data)
end)

-- https://files.catbox.moe/4wwq2h.json

function mariogalaxy(s)
    for w,e in pairs(mariogalaxywords) do
        if not e:find("regional") then 
            local f = (" "..s.." "):lower():find(" "..w.." ")
            if f then
                s = s:sub(1,f-1).." "..e.." "..s:sub(f)
            end
        end
    end
    return s
end
