import std.sumtype;

/// A [tagged union](https://en.wikipedia.org/wiki/Tagged_union) that can hold a single value from any of a specified set of types.
struct SumType(Types...);
