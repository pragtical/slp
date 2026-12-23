return {
  ["operators"] = { "." },
  ["version"] = 1,
  ["language"] = "CUE",
  ["files"] = { "%.cue$" },
  ["words"] = {
    ["keyword"] = "for import let package",
    ["literal"] = "false true",
    ["type"] = "bool float int16 int32 number string uint16 uint32 uint8",
  },
}
