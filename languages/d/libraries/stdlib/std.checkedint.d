import std.checkedint;

/// Checked integral type wraps an integral `T` and customizes its behavior with the help of a `Hook` type. The type wrapped must be one of the predefined integrals (unqualified), or another instance of `Checked`.
struct Checked(T, Hook = Abort);
/// Queries whether a $(D Checked!(T, WithNaN)) object is not a number (NaN).
bool isNaN(T)(const Checked!(T, WithNaN) x);
/// Raise the first argument to the power of the second.
auto pow(L, R)(const L lhs, const R rhs, ref bool overflow);
