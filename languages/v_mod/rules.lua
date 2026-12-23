return require("plugins.slp.scanners.language").build {
  record_blocks = { open = "{", close = "}", separator = "," },
  records = {
    { "property", "^()([%w_]+)%s*:" },
  },
  name = "V Mod",
  style = "data",
  comment = "//",
  block = { "/*", "*/" },
}
