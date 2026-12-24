---Identify Elixir expression regions in HEEx templates.

return require("plugins.slp.scanners.language").build {
  embeddings = {
    base = "HTML",
    { open = "<%%!%-%-", close = "%-%-%%>" },
    { open = "<%%%%", close = "%%>" },
    {
      open = "<[sS][tT][yY][lL][eE]%f[%s>]",
      close = "</[sS][tT][yY][lL][eE]%s*>",
    },
    {
      open = "<[sS][cC][rR][iI][pP][tT]%f[%s>]",
      close = "</[sS][cC][rR][iI][pP][tT]%s*>",
    },
    { open = "<%%#", close = "%%>" },
    { open = "<%%[=_%-]?", close = "[_%-]?%%>", language = "Elixir" },
    { open = "{", close = "}", language = "Elixir" },
  },
  interpolation = {
    { unquoted = true, { "{", "}" }, { "<%=", "%>" } },
  },
  name = "HEEx",
  style = "markup",
  block = { "<!--", "-->" },
  markup = require("plugins.slp.languages.html.rules").markup,
}
