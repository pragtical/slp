---Use the Lisp scanner with cel7 line comments.

return require("plugins.slp.scanners.language").build {
  name = "cel7",
  style = "lisp",
  comment = ";",
}
