---Recognize module version entries in go.sum.

return require("plugins.slp.scanners.language").build {
  records = {
    { "module", "^()([^%s]+)%s+v" },
  },
  name = "Go Sum",
  style = "config",
}
