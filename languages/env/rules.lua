---Index environment assignments by variable name.

return require("plugins.slp.scanners.language").build {
  interpolation = {
    {
      unquoted = true,
      quotes = { '"' },
      escape = "\\",
      escapes = { "$$" },
      { "${", "}", names = true, library = true },
      { "$", names = true, library = true },
    },
  },
  records = {
    { "variable", "^export%s+()([%w_]+)%s*=" },
    { "variable", "^()([%w_]+)%s*=" },
  },
  name = "language_env",
  style = "data",
  comment = "#",
}
