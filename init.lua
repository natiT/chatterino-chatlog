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

local function find_user_id(channel, login)
    local messages = channel:message_snapshot(1000)
    for i = #messages, 1, -1 do
        local message = messages[i]
        if message.login_name == login and message.user_id ~= "" then
            return message.user_id
        end
    end
end

c2.register_command("/chatlog-url", function(ctx)
    local url = ctx.words[2]
    if not url then
        ctx.channel:add_system_message("URL: " .. (load_url() or "nicht gesetzt"))
        return
    end
    if not url:match("^https?://") or not (url:find("{user}", 1, true) or url:find("{userid}", 1, true)) then
        ctx.channel:add_system_message("Format: /chatlog-url https://example.com/search?username={user} (oder {userid})")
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
    local values = { user = user }
    if template:find("{userid}", 1, true) then
        values.userid = find_user_id(ctx.channel, user)
        if not values.userid then
            ctx.channel:add_system_message("Keine User-ID: " .. user .. " hat hier nichts geschrieben.")
            return
        end
    end
    local url = template:gsub("{(%a+)}", values)
    ctx.channel:send_message("/openurl " .. url, true)
end)
