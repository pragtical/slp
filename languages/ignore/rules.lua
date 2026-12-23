return require("plugins.slp.scanners.language").build {
  records = {
    { "pattern", "^()([^%c]+)" },
  },
  name = ".ignore file",
  style = "config",
  comment = "#",
}
