return require("plugins.slp.scanners.language").build {
  records = {
    { "property", "^()([%w_%-]+)%s*:" },
  },
  name = "GABC",
  style = "sections",
  comment = "%",
}
