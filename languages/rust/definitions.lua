return {
  ["operators"] = { ".", "::" },
  ["namespace_operators"] = { "::" },
  ["version"] = 1,
  ["language"] = "Rust",
  ["files"] = { "%.rs$" },
  ["words"] = {
    ["keyword"] = "Self as async await break const continue crate dyn else enum extern fn for if impl in let loop match mod move mut pub ref return self static struct super trait type unsafe use where while",
    ["literal"] = "None Option Result Some false true",
    ["macro"] = "assert assert_eq dbg eprintln format panic print println todo vec write writeln",
    ["type"] = "String bool char f128 f32 f64 i128 i16 i32 i64 i8 isize str u128 u16 u32 u64 u8 usize",
  },
}
