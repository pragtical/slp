return {
  ["operators"] = { "." },
  ["namespace_operators"] = { "." },
  ["version"] = 1,
  ["language"] = "D",
  ["files"] = { "%.d$", "%.di$" },
  ["words"] = {
    ["keyword"] = "__FILE_FULL_PATH__ __FILE__ __FUNCTION__ __LINE__ __MODULE__ __PRETTY_FUNCTION__ __gshared __parameters __traits __vector abstract alias align asm assert auto body break case cast catch class const continue debug default delegate deprecated do else enum export extern final finally for foreach foreach_reverse function goto if immutable import in inout interface invariant is lazy macro mixin module new nothrow out override package pragma private protected public pure ref return scope shared static struct super switch synchronized template this throw try typeid typeof union unittest version void while with",
    ["literal"] = "false null true",
    ["type"] = "bool byte cdouble cent cfloat char creal dchar double float idouble ifloat int ireal long real short ubyte ucent uint ulong ushort wchar",
  },
}
