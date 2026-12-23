return {
  ["operators"] = { "." },
  ["namespace_operators"] = { "." },
  ["version"] = 1,
  ["language"] = "V",
  ["files"] = { "%.v$", "%.vsh$", "%.vh$" },
  ["headers"] = { "^#!.*[ /]v\n" },
  ["words"] = {
    ["function"] = "eprint eprintln exit panic print print_backtrace println",
    ["keyword"] = "#flag #include #pkgconfig #preinclude __global __offsetof as asm assert atomic break const continue defer else enum fn for go goto if import in interface is isreftype lock match module mut or pub return rlock select shared sizeof spawn static struct type typeof union unsafe volatile",
    ["literal"] = "false nil none true",
    ["type"] = "$alias $array $array_dynamic $array_fixed $compile_error $compile_warn $else $embed_file $enum $env $float $function $if $int $interface $map $option $struct $sumtype $tmpl @COLUMN @FILE @FILE_LINE @FN @LINE @LOCATION @METHOD @MOD @STRUCT @VCURRENTHASH @VEXE @VEXEROOT @VHASH @VMODROOT @VMOD_FILE any bool byte chan char f32 f64 i128 i16 i64 i8 int isize map rune string thread u128 u16 u32 u64 u8 usize voidptr",
  },
}
