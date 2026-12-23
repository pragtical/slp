return {
  ["operators"] = { "." },
  ["version"] = 1,
  ["language"] = "Nim",
  ["files"] = { "%.nim$", "%.nims$", "%.nimble$" },
  ["words"] = {
    ["keyword"] = "addr and as asm bind block break case cast concept const continue converter defer discard distinct div do elif else end enum except export finally for from func if import in include interface is isnot iterator let macro method mixin mod not notin object of or out proc ptr raise ref return shl shr static template try tuple type using var when while xor yield",
    ["literal"] = "false nil true",
    ["type"] = "any auto bool byte cchar cdouble cfloat char cint clong clongdouble clonglong cschar cshort csize csize_t cstring cstringArray cuchar cuint culong culonglong cushort float float32 float64 int int16 int32 int64 int8 pointer string typed typedesc uint uint16 uint32 uint64 uint8 untyped void",
  },
}
