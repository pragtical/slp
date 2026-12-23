return {
  ["operators"] = { ".", "\\" },
  ["include"] = { "Lua" },
  ["version"] = 1,
  ["language"] = "MoonScript",
  ["files"] = { "%.moon$" },
  ["headers"] = { "^#!.*[ /]moon" },
  ["words"] = {
    ["keyword"] = "-> and as break class continue do else elseif export extends for from if import in not or return switch then unless using when while with",
    ["literal"] = "false nil true",
    ["type"] = "# self super",
  },
}
