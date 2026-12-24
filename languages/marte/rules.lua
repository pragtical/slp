---Configure the data scanner for MARTe configuration files.

return require("plugins.slp.scanners.language").build {
  record_blocks = { open = "{", close = "}" },
  records = {
    { "object", "^[%+%$]()([%w_]+)%s*=" },
    { "property", "^()([%w_]+)%s*=" },
  },
  value_pattern = "([%w_]+)%s*=%s*[%w_]*$",
  name = "MARTe",
  style = "data",
  comment = "//",
  block = { "/*", "*/" },
}
