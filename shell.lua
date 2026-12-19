-- Balatro DS standalone launcher (replaces MicroLua's file-browser shell.lua)
-- Starts the game straight away, and sends its save files to the SD card.

-- The ROM is read-only (NitroFS), so save.dat / profile.dat / memlog.txt are
-- redirected to files in the root of the SD card.
local real_open = io.open
local redirect = {
    ["save.dat"]    = "balatro_save.dat",
    ["profile.dat"] = "balatro_profile.dat",
    ["memlog.txt"]  = "balatro_memlog.txt",
}
local roots = { "fat:/", "sd:/" }
io.open = function(path, mode)
    local r = redirect[path]
    if not r then return real_open(path, mode) end
    for _, root in ipairs(roots) do
        local f = real_open(root .. r, mode)
        if f then return f end
    end
    return nil, "no writable storage"
end

local function exists(p)
    local f = real_open(p, "r")
    if f then f:close() return true end
    return false
end

local function show_error(msg)
    Controls.read()
    while not Keys.newPress.Start do
        Controls.read()
        screen.drawFillRect(SCREEN_UP, 0, 0, 255, 191, Color.new(0, 0, 20))
        screen.drawFillRect(SCREEN_DOWN, 0, 0, 255, 191, Color.new(0, 0, 20))
        screen.drawTextBox(SCREEN_UP, 4, 4, 251, 187, msg, Color.new(31, 31, 31))
        screen.print(SCREEN_DOWN, 4, 4, "Press START", Color.new(31, 31, 31))
        render()
    end
end

local dir
if exists("/game/index.lua") then dir = "/game"            -- embedded in the ROM
elseif exists("/balatro/index.lua") then dir = "/balatro"   -- SD card fallback
end

if not dir then
    show_error("Balatro DS: game files not found.\n\n" ..
               "Single-file build: your loader did not give the ROM access " ..
               "to its own files.\n\n" ..
               "Use the SD-card build instead: copy the lua/ and balatro/ " ..
               "folders to the root of the SD card.")
    os.exit()
end

System.changeDirectory(dir)
dofile("index.lua")

-- The game returned (START on the title screen): leave to the loader.
pcall(os.exit)
while true do render() end
