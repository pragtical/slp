return require("plugins.slp.scanners.language").build {
  opaque = { { '"""', '"""', "\\" }, { "'''", "'''" } },
  levels = {
    section = function(_, name)
      local path = name
        :gsub('"[^"]*"', function(part) return (part:gsub("%.", "\1")) end)
        :gsub("'[^']*'", function(part) return (part:gsub("%.", "\1")) end)
        :gsub("%s*%.%s*", ".")
      local _, dots = path:gsub("%.", "")
      return dots + 1, path
    end,
  },
  records = {
    { "section", "^%[+%s*()([^%]]+)%]+" },
    { "property", "^[\"']?()([%w_%.%-]+)[\"']?%s*=" },
  },
  name = "TOML",
  style = "data",
  comment = "#",
}
