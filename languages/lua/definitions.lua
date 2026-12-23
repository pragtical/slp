return {
  ["operators"] = { ".", ":" },
  ["version"] = 1,
  ["language"] = "Lua",
  ["files"] = { "%.lua$", "%.rockspec$" },
  ["extensions"] = { "lua" },
  ["headers"] = { "^#!.*[ /]lua" },
  ["words"] = {
    ["keyword"] = "and break do else elseif end for function global goto if in local not or repeat return then until while",
    ["literal"] = "false nil true",
    ["type"] = "self",
  },
}
