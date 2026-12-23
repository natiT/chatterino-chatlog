local URL_FILE = "url.txt"

local function load_url()
    local file = io.open(URL_FILE, "r")
    if not file then return nil end
    local url = file:read("l")
    file:close()
    return url
end

local function save_url(url)
    local file, err = io.open(URL_FILE, "w")
    if not file then return false, err end
    file:write(url)
    file:close()
    return true
end

c2.register_command("/chatlog-url", function(ctx)
    local url = ctx.words[2]
    if not url then
        ctx.channel:add_system_message("URL: " .. (load_url() or "nicht gesetzt"))
        return
    end
    if not url:match("^https?://") or not url:find("{user}", 1, true) then
        ctx.channel:add_system_message("Format: /chatlog-url https://example.com/search?username={user}")
        return
    end
    local ok, err = save_url(url)
    ctx.channel:add_system_message(ok and "URL gespeichert." or ("Fehler: " .. tostring(err)))
end)

c2.register_command("/chatlog", function(ctx)
    local user = (ctx.words[2] or ""):gsub("^@", ""):gsub(",$", ""):lower()
    if not user:match("^[a-z0-9_]+$") then
        ctx.channel:add_system_message("Nutzung: /chatlog <user>")
        return
    end
    local template = load_url()
    if not template then
        ctx.channel:add_system_message("Erst setzen: /chatlog-url https://example.com/search?username={user}")
        return
    end
    local url = template:gsub("{user}", function() return user end)
    ctx.channel:send_message("/openurl " .. url, true)
end)
