---Scan mount table entries as configuration records.

return require("plugins.slp.scanners.language").build {
  records = {
    { "mount", "^%S+%s+()(%S+)" },
  },
  name = "fstab",
  style = "config",
  comment = "#",
}
