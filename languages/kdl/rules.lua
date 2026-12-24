---Configure the data scanner for KDL documents.

return require("plugins.slp.scanners.language").build {
  record_blocks = { open = "{", close = "}", separator = ";" },
  records = {
    { "element", "^[\"']?()([%w_.%-%:]+)" },
  },
  name = "KDL",
  style = "data",
  comment = "//",
  block = { "/*", "*/" },
}
