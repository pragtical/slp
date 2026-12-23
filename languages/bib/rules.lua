return require("plugins.slp.scanners.language").build {
  records = {
    { "entry", "^@%w+%s*[{%(]%s*()([^,]+)," },
  },
  name = "BibTeX",
  style = "sections",
  comment = "%",
}
