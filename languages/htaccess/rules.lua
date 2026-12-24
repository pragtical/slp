---Index Apache configuration directives and sections.

return require("plugins.slp.scanners.language").build {
  interpolation = {
    {
      unquoted = true,
      quotes = { '"', "'" },
      escape = "\\",
      { "${", "}", names = true },
    },
  },
  record_blocks = {
    start_pattern = "^<%a",
    end_pattern = "^</",
    label = "^<(%a[^>]*)>",
  },
  records = {
    { "variable", "^Define%s+()([%w_]+)" },
    { "section", "^<()([%w]+)" },
    { "directive", "^()([%w_]+)" },
  },
  value_pattern = "([%w_]+)%s+[%w_]*$",
  name = ".htaccess File",
  style = "config",
  comment = "#",
}
