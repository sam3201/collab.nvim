local function plugin_root()
  -- path to THIS file: .../lua/collab/collab.lua
  local src = debug.getinfo(1, "S").source:sub(2)
  local dir = vim.fn.fnamemodify(src, ":p:h")  -- .../lua/collab
  local root = vim.fn.fnamemodify(dir, ":h:h") -- .../ (plugin root)
  return root
end

local function default_bridge_script()
  return plugin_root() .. "/js/nvim_bridge.js"
end

pcall(function()
  require("collab").setup()
end)
