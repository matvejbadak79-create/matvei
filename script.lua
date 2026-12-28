local base = "https://raw.githubusercontent.com/matvei2920-lab/matveibodak/main/"
loadstring(game:HttpGet(base .. "config.lua?t=" .. os.time()))()
loadstring(game:HttpGet(base .. "logic.lua?t=" .. os.time()))()
loadstring(game:HttpGet(base .. "ui.lua?t=" .. os.time()))()
