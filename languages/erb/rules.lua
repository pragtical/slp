---Project Ruby expressions from ERB markup.

local ruby = require "plugins.slp.languages.ruby.rules"

return require("plugins.slp.scanners.language").build {
  accessors = ruby.accessors,
  library_static = ruby.library_static,
  is_static = ruby.is_static,
  embeddings = {
    base = "HTML",
    { open = "<%%%%", close = "%%>" },
    { open = "<%%#", close = "%%>" },
    { open = "<%%[=_%-]?", close = "[_%-]?%%>", language = "Ruby" },
  },
  interpolation = {
    {
      unquoted = true,
      quotes = { '"', "'" },
      escapes = { "<%%", "<%#" },
      { "<%=", "%>" },
      { "<%-", "%>" },
      { "<%", "%>" },
    },
  },
  name = "html-eruby",
  style = "markup",
  block = { "<!--", "-->" },
  markup = require("plugins.slp.languages.html.rules").markup,
}
