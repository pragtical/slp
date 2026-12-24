---Project Elixir expressions from EEx templates.

return require("plugins.slp.scanners.language").build {
  embeddings = {
    base = "HTML",
    { open = "<%%%%", close = "%%>" },
    { open = "<%%#", close = "%%>" },
    { open = "<%%[=_%-]?", close = "[_%-]?%%>", language = "Elixir" },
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
  name = "Elixir Template",
  style = "markup",
  block = { "<!--", "-->" },
  markup = require("plugins.slp.languages.html.rules").markup,
}
