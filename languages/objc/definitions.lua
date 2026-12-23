return {
  ["operators"] = { ".", "->" },
  ["version"] = 1,
  ["language"] = "Objective-C",
  ["files"] = { "%.h$", "%.m$" },
  ["include"] = { "C" },
  ["words"] = {
    ["keyword"] = "auto break case const continue default do else elseif enum extern for goto if inline return static struct switch then typedef union void volatile while",
    ["literal"] = "NULL false nil true",
    ["type"] = "bool char double float int long short unsigned",
  },
}
