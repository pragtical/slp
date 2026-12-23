return {
  ["operators"] = { "." },
  ["namespace_operators"] = { "." },
  ["version"] = 1,
  ["language"] = "Go",
  ["files"] = { "%.go$" },
  ["words"] = {
    ["keyword"] = "break case chan const continue default defer else fallthrough for func go goto if import interface package range return select struct switch type var",
    ["literal"] = "false nil true",
    ["type"] = "bool byte complex128 complex64 error float32 float64 int int16 int32 int64 int8 iota map rune string uint uint16 uint32 uint64 uint8 uintptr",
  },
}
