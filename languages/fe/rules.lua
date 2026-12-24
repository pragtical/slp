---Use the Lisp scanner with fe line comments.

return require("plugins.slp.scanners.language").build {
  name = "fe",
  style = "lisp",
  comment = ";",
}
