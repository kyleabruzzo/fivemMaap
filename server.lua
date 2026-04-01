local config = {}
local playerpositions = {}
local resourcepath = GetResourcePath(GetCurrentResourceName())
local basepath = "/" .. GetCurrentResourceName()

local function loadconfig()
    local file = io.open(resourcepath .. "/config.json", "r")
    if file then
        local content = file:read("*a")
        file:close()
        config = json.decode(content) or {}
    end
    if not config.pageTitle then
        config.pageTitle = "Paylune's Dynmap"
    end
end

local function getcontenttype(path)
    local ext = path:match("%.([^%.]+)$")
    if not ext then return "application/octet-stream" end
    ext = ext:lower()
    local types = {
        html = "text/html",
        css = "text/css",
        js = "application/javascript",
        json = "application/json",
        png = "image/png",
        jpg = "image/jpeg",
        jpeg = "image/jpeg",
        svg = "image/svg+xml",
        ico = "image/x-icon",
        woff = "font/woff",
        woff2 = "font/woff2",
        ttf = "font/ttf"
    }
    return types[ext] or "application/octet-stream"
end

local function servefile(filepath, res)
    local file = io.open(filepath, "rb")
    if not file then
        res.writeHead(404, { ["Content-Type"] = "text/plain" })
        res.send("Not Found")
        return
    end
    local content = file:read("*a")
    file:close()
    res.writeHead(200, { ["Content-Type"] = getcontenttype(filepath) })
    res.send(content)
end

local function handlerequest(req, res)
    local path = req.path

    if path:find(basepath) == 1 then
        path = path:sub(#basepath + 1)
    end

    if path == "" or path == "/" then
        path = "/index.html"
    end

    if path == "/players" then
        local players = {}
        for id, pos in pairs(playerpositions) do
            table.insert(players, {
                id = id,
                name = pos.name,
                x = pos.x,
                y = pos.y,
                z = pos.z
            })
        end
        res.writeHead(200, {
            ["Content-Type"] = "application/json",
            ["Access-Control-Allow-Origin"] = "*"
        })
        res.send(json.encode(players))
        return
    end

    if path == "/config" then
        res.writeHead(200, {
            ["Content-Type"] = "application/json",
            ["Access-Control-Allow-Origin"] = "*"
        })
        res.send(json.encode({ pageTitle = config.pageTitle }))
        return
    end

    local filepath = resourcepath .. "/web/public" .. path
    filepath = filepath:gsub("//", "/")
    servefile(filepath, res)
end

RegisterNetEvent("fivemMaap:updatePosition", function(x, y, z)
    local src = source
    local name = GetPlayerName(src)
    if name then
        playerpositions[src] = { name = name, x = x, y = y, z = z }
    end
end)

AddEventHandler("playerDropped", function()
    playerpositions[source] = nil
end)

loadconfig()
SetHttpHandler(handlerequest)
