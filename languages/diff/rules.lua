return require("plugins.slp.scanners.language").build {
  levels = { file = 1 },
  records = {
    { "file", "^%+%+%+%s+()([^%s]+)" },
    { "section", "^@@.-@@%s+()([^%c]+)" },
  },
  name = "Diff",
  style = "sections",
}
