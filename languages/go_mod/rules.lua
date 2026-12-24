---Index module metadata and dependency declarations in go.mod.

return require("plugins.slp.scanners.language").build {
  record_blocks = { open = "(", close = ")" },
  records = {
    { "module", "^module%s+()([^%s]+)" },
    { "dependency", "^require%s+()([^%s%(]+)" },
    { "dependency", "^replace%s+()([^%s%(]+)" },
    { "dependency", "^()([%w_.%-]+/[^%s]+)%s+v" },
    { "directive", "^()([%w]+)%s" },
  },
  name = "Go Mod",
  style = "config",
  comment = "//",
  block = { "/*", "*/" },
}
