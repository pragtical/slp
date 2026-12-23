import std.functional;
/// Takes a function of (potentially) many arguments, and returns a function taking one argument and returns a callable taking the rest. `f(x, y) == curry(f)(x)(y)`
auto curry(T)(T t);

/// Pipes functions in sequence. Offers the same functionality as `compose`, but with functions specified in reverse order. This may lead to more readable code in some situation because the order of execution is the same as lexical order.
alias pipe(fun...);

/// Convert a callable to a delegate with the same parameter list and return type, avoiding heap allocations and use of auxiliary storage.
auto toDelegate(F)(auto ref F fp);
