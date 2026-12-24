local Search = require "plugins.slp.importsearch"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "\\input%s*",
      "\\include%s*",
      quotes = "",
      delimiters = { ["{"] = "}" },
      reject = "[\\%%]",
    },
  },
  import_search = Search.new {
    packages = function(project)
      project.add("texmf/tex/latex", nil, ".")
      local root = project.getenv("TEXMFHOME")
        or project.home and project.home .. "/texmf"
      if root then project.cache(root .. "/tex/latex", nil, ".") end
    end,
    literal = Search.members("tex", "sty", "cls"),
    files = { "?", "?.tex", "?.sty" },
    relative = true,
    env = { "TEXINPUTS" },
  },
  imports = {
    ["\\"] = function(text, add)
      local command, body = text:match("^%s*\\(%a+)%s*{([^}]+)}")
      if
        command == "input"
        or command == "include"
        or command == "usepackage"
      then
        for name in body:gmatch("[^,%s]+") do
          add(name)
        end
      end
    end,
  },
  embeddings = {
    labels = true,
    { open = "%%", close = "\n" },
    {
      open = "\\begin%s*{minted}%s*%b[]%s*{([%w_+#%-]+)}",
      close = "\\end%s*{minted}",
      resolve = require("plugins.slp.languages").resolve,
    },
    {
      open = "\\begin%s*{minted}%s*{([%w_+#%-]+)}",
      close = "\\end%s*{minted}",
      resolve = require("plugins.slp.languages").resolve,
    },
    {
      open = "\\begin%s*{lstlisting}%s*%[[^%]]-language%s*=%s*([%w_+#%-]+)[^%]]*%]",
      close = "\\end%s*{lstlisting}",
      resolve = require("plugins.slp.languages").resolve,
    },
    {
      open = "\\begin%s*{luacode%*?}",
      close = "\\end%s*{luacode%*?}",
      language = "Lua",
    },
  },
  prose = true,
  levels = {
    section = function(text)
      local command = text:match("^\\(%a+)")
      return ({
        title = 1,
        part = 2,
        chapter = 3,
        section = 4,
        subsection = 5,
        subsubsection = 6,
      })[command]
    end,
  },
  records = {
    { "label", "^\\label%s*{()([^}]+)}" },
    { "macro", "^\\newcommand%s*{?\\()([%w@]+)" },
    { "section", "^\\%w*section%*?%s*{()([^}]+)}" },
    { "section", "^\\chapter%*?%s*{()([^}]+)}" },
    { "section", "^\\part%*?%s*{()([^}]+)}" },
    { "section", "^\\title%s*{()([^}]+)}" },
  },
  name = "TeX",
  style = "sections",
  comment = "%",
}
