-- Von setup.sh aufgerufen: installiert die Parser aus ensure_installed und wartet, bis sie fertig sind.
local ok, fehler = pcall(function()
  local plugin = require("lazy.core.config").plugins["nvim-treesitter"]
  local sprachen = require("lazy.core.plugin").values(plugin, "opts", false).ensure_installed
  require("nvim-treesitter").install(sprachen):wait(300000)
  for _, sprache in ipairs(sprachen) do
    assert(vim.treesitter.language.add(sprache), "Parser fehlt: " .. sprache)
  end
end)
if not ok then
  io.stderr:write(tostring(fehler) .. "\n")
  vim.cmd.cq()
end
