return require("plugins.slp.scanners.language").build {
  name = "Brainfuck",
  style = "tape",
  records = { { "loop", "^()(%[)" } },
  record_blocks = { open = "[", close = "]", emit_open = true },
}
