return {
  ["operators"] = { "." },
  ["namespace_operators"] = { "::" },
  ["version"] = 1,
  ["language"] = "C3",
  ["files"] = { "%.c3$", "%.c3i$", "%.c3t$" },
  ["words"] = {
    ["keyword"] = "$Typefrom $Typeof $assert $case $default $defined $echo $else $embed $endfor $endforeach $endif $endswitch $error $eval $exec $expand $feat $feature $for $foreach $if $include $reflect $stringify $switch $vaarg alias asm assert attrmacro bitstruct break case catch const constdef constset continue default defer do else enum excuse extern fn for foreach foreach_r if import inline interface lengthof macro module nextcase return static struct switch tlocal try typedef union var while",
    ["literal"] = "false null true",
    ["type"] = "any bfloat bool char double fault float float128 float16 ichar int int128 iptr long short sz typeid uint uint128 ulong untypedlist uptr ushort usz void",
  },
}
