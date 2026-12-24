---Use nested object and array boundaries to organize JSON keys.

return require("plugins.slp.scanners.language").build {
  name = "JSON",
  style = "data",
  comment = "//",
  block = { "/*", "*/" },
  revision = 1,
  single_quotes = false,
  structure = {
    containers = {
      ["{"] = { close = "}", kind = "object" },
      ["["] = { close = "]", kind = "array", indexed = true },
    },
    key = ":",
    separator = ",",
    number = "%-?%d+%.?%d*[eE]?[+-]?%d*",
    types = { ["true"] = "boolean", ["false"] = "boolean", null = "null" },
  },
}
