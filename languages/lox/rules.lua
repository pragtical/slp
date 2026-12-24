---Describe Lox functions and classes with the shared code scanner.

return require("plugins.slp.scanners.language").build {
  construction = {
    kinds = { "class" },
    method = "init",
    declare = true,
    direct = true,
  },
  returns = {
    keyword = "return",
    stop = "^(.-)%s*[;}]",
    patterns = { "^([%u][%w_.]*)%s*%b()$" },
  },
  bases = { extends = true, is = true },
  receivers = { this = "owner", super = "base" },
  constructors = { "^new%s+([%w_.]+)" },
  name = "Lox",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "fun",
  blocks = "braces",
}
