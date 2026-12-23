import std.math.remainder;

/// Calculates the remainder from the calculation x/y. Returns: The value of x - i * y, where i is the number of times that y can be completely subtracted from x. The result has the same sign as x.
real fmod(real x, real y);

/// Breaks x into an integral part and a fractional part, each of which has the same sign as x. The integral part is stored in i.
real modf(real x, ref real i);

/// Breaks x into an integral part and a fractional part, each of which has the same sign as x. The integral part is stored in i.
double modf(double x, ref double i);

/// Breaks x into an integral part and a fractional part, each of which has the same sign as x. The integral part is stored in i.
float modf(float x, ref float i);

/// Calculate the remainder x REM y, following IEC 60559.
real remainder(real x, real y);
/// Compute the floating-point remainder and return low bits of the integer quotient through the output argument. `remquo(5.1, 3.0, n).feqrel(-0.9) > 16 && n == 2`.
real remquo(real x, real y, out int n);
