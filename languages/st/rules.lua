---Configure PLC Structured Text declarations and comments.

return require("plugins.slp.scanners.language").build {
  name = "PLC Structured Text IEC 61131-3",
  style = "code",
  comment = "//",
  block = { "(*", "*)" },
  functions = "function function_block program",
  fold = true,
  blocks = "end",
}
