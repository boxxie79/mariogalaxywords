local mariogalaxywords = {}

if host:isHost() and file:exists("mariogalaxywords.json") then
    mariogalaxywords = parseJson(file:readString("mariogalaxywords.json"))
end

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
