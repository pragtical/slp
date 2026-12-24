---Extract named sections from a GABC score.

return require("plugins.slp.scanners.language").build {
  records = {
    { "property", "^()([%w_%-]+)%s*:" },
  },
  name = "GABC",
  style = "sections",
  comment = "%",
}
