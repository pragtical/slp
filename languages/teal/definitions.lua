return {
  ["operators"] = { ".", ":" },
  ["version"] = 1,
  ["language"] = "Teal",
  ["files"] = { "%.tl$", "%.d.tl$" },
  ["words"] = {
    ["keyword"] = "and break do else elseif end enum for function global goto if in local not or record repeat return then until while",
    ["literal"] = "false nil true",
    ["type"] = "any boolean number string thread",
  },
  ["include"] = { "Lua" },
}
