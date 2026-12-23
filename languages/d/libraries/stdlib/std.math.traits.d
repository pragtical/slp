import std.math.traits;
/// Determines if $(D_PARAM x) is NaN. Params: x = a floating point number. Returns: `true` if $(D_PARAM x) is Nan.
bool isNaN(X)(X x);
/// Determines if $(D_PARAM x) is finite. Params: x = a floating point number. Returns: `true` if $(D_PARAM x) is finite.
bool isFinite(X)(X x);
/// Need one for each format because subnormal floats might be converted to normal reals.
bool isNormal(X)(X x);
/// Determines if $(D_PARAM x) is subnormal. Subnormals (also known as "denormal number"), have a 0 exponent and a 0 most significant mantissa bit. Params: x = a floating point number. Returns: `true` if $(D_PARAM x) is a denormal number.
bool isSubnormal(X)(X x);
/// Determines if $(D_PARAM x) is $(PLUSMN)$(INFIN). Params: x = a floating point number. Returns: `true` if $(D_PARAM x) is $(PLUSMN)$(INFIN).
bool isInfinity(X)(X x);

/// Is the binary representation of x identical to y?
bool isIdentical(real x, real y);

/// Return 1 if sign bit of e is set, 0 if not.
int signbit(X)(X x);

/// Params: to = the numeric value to use from = the sign value to use Returns: a value composed of to with from's sign bit.
R copysign(R, X)(R to, X from);

/// Params: to = the numeric value to use from = the sign value to use Returns: a value composed of to with from's sign bit.
R copysign(R, X)(X to, R from);

/// Returns `-1` if `x < 0`, `x` if `x == 0`, `1` if `x > 0`, and `NaN` if x==`NaN`.
F sgn(F)(F x);

/// Check whether a number is an integer power of two.
bool isPowerOf2(X)(const X x);
