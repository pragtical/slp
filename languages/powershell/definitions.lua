return {
  ["operators"] = { ".", "::", "?." },
  ["namespace_operators"] = { "." },
  ["sigils"] = { "$" },
  ["version"] = 1,
  ["language"] = "PowerShell",
  ["files"] = {
    "%.ps1$",
    "%.psm1$",
    "%.psd1$",
    "%.ps1xml$",
    "%.pssc$",
    "%.psrc$",
    "%.cdxml$",
  },
  ["words"] = {
    ["function"] = "begin end exit inlinescript parallel process select sequence where",
    ["keyword"] = "CmdletBinding Parameter ValidateScript break catch class configuration continue data default do dynamicparam else elseif enum filter finally for foreach function if in param return switch throw trap try until while workflow",
    ["literal"] = "false true",
  },
}
