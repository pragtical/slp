return {
  ["operators"] = { "." },
  ["version"] = 1,
  ["language"] = "Jiyu",
  ["files"] = { "%.jiyu$", "%.jyu$" },
  ["words"] = {
    ["keyword"] = "break case continue defer else enum fallthrough for framework func if let library return struct switch typealias union using var while",
    ["literal"] = "false null true",
    ["type"] = "#clang_import #file #filepath #if #import #line #load @c_function @export @flags @metaprogram Type alignof bool cast double float int int128 int16 int32 int64 int8 offsetof sizeof strideof string temporary_c_vararg type_info type_of uint uint128 uint16 uint32 uint64 uint8 void",
  },
}
