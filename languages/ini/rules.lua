---Organize INI assignments by section.

---Limit property interpolation to the optional section prefix.
---@param body string
local function property(body)
  local scope, name = body:match("^([%w_.%-]+):([%w_.%-]*)$")
  if not name then name = body:match("^[%w_.%-]*$") end
  if name then
    return {
      names = { property = true },
      partial = name,
      container = "section",
      scope = scope,
    }
  end
end

return require("plugins.slp.scanners.language").build {
  interpolation = {
    {
      quotes = { '"', "'" },
      unquoted = true,
      escapes = { "%%", "$$" },
      { "%(", ")", context = property },
      { "${", "}", context = property },
    },
  },
  single_quotes = false,
  levels = { section = 1 },
  records = {
    { "section", "^%[%s*()([^%]]+)%]" },
    { "property", "^()([%w_%.%-]+)%s*[:=]" },
  },
  name = "INI",
  style = "data",
  comment = ";",
}
