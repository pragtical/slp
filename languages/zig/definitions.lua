return {
  ["operators"] = { "." },
  ["namespace_operators"] = { "." },
  ["version"] = 1,
  ["language"] = "Zig",
  ["files"] = { "%.zig$" },
  ["words"] = {
    ["keyword"] = "align allowzero and anyframe anytype asm async await break callconv cancel catch ccc comptime const continue defer else enum errdefer error export extern fn for if inline linksection nakedcc noalias noasync nosuspend opaque or orelse packed pub resume return stdcallcc struct suspend switch test threadlocal try union unreachable usingnamespace var volatile while",
    ["literal"] = "false null true undefined",
    ["type"] = "anyerror bool c_int c_long c_longdouble c_longlong c_short c_uint c_ulong c_ulonglong c_ushort c_void comptime_float comptime_int f128 f16 f32 f64 f80 isize noreturn type usize void",
  },
}
