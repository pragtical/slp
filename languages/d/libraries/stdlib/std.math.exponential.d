import std.math.exponential;

/// Computes integer to floating point powers.
real pow(I, F)(I x, F y);

/// Calculates e`x`.
real exp(real x);

/// Calculates e`x`.
double exp(double x);

/// Calculates e`x`.
float exp(float x);

/// Calculates the value of the natural logarithm base (e) raised to the power of x, minus 1.
real expm1(real x);

/// Calculates the value of the natural logarithm base (e) raised to the power of x, minus 1.
double expm1(double x);

/// Calculates the value of the natural logarithm base (e) raised to the power of x, minus 1.
float expm1(float x);

/// Calculates 2`x`.
real exp2(real x);

/// Calculates 2`x`.
double exp2(double x);

/// Calculates 2`x`.
float exp2(float x);

/// Separate floating point value into significand and exponent.
T frexp(T)(const T value, out int exp);

/// Extracts the exponent of x as a signed integral value.
int ilogb(T)(const T x);

/// Extracts the exponent of x as a signed integral value.
int ilogb(T)(const T x);

/// Extracts the exponent of x as a signed integral value.
int ilogb(T)(const T x);

/// Compute n * 2`exp` References: frexp
real ldexp(real n, int exp);

/// Compute n * 2`exp` References: frexp
double ldexp(double n, int exp);

/// Compute n * 2`exp` References: frexp
float ldexp(float n, int exp);

/// Calculate the natural logarithm of x.
real log(real x);

/// Calculate the natural logarithm of x.
double log(double x);

/// Calculate the natural logarithm of x.
float log(float x);
/// Calculate the natural logarithm of x.
real log(int x);
/// Calculate the natural logarithm of x.
real log(uint x);
/// Calculate the natural logarithm of x.
real log(long x);
/// Calculate the natural logarithm of x.
real log(ulong x);

/// Calculate the base-10 logarithm of x.
real log10(real x);

/// Calculate the base-10 logarithm of x.
double log10(double x);

/// Calculate the base-10 logarithm of x.
float log10(float x);
/// Calculate the base-10 logarithm of x.
real log10(int x);
/// Calculate the base-10 logarithm of x.
real log10(uint x);
/// Calculate the base-10 logarithm of x.
real log10(long x);
/// Calculate the base-10 logarithm of x.
real log10(ulong x);

/// Calculates the natural logarithm of 1 + x.
real log1p(real x);

/// Calculates the natural logarithm of 1 + x.
double log1p(double x);

/// Calculates the natural logarithm of 1 + x.
float log1p(float x);
/// Calculates the natural logarithm of 1 + x. `log1p(-1.0) == -real.infinity`.
real log1p(int x);
/// Calculates the natural logarithm of 1 + x. `log1p(-1.0) == -real.infinity`.
real log1p(uint x);
/// Calculates the natural logarithm of 1 + x. `log1p(-1.0) == -real.infinity`.
real log1p(long x);
/// Calculates the natural logarithm of 1 + x. `log1p(-1.0) == -real.infinity`.
real log1p(ulong x);

/// Calculates the base-2 logarithm of x: `log, 2`x
real log2(real x);

/// Calculates the base-2 logarithm of x: `log, 2`x
double log2(double x);

/// Calculates the base-2 logarithm of x: `log, 2`x
float log2(float x);
/// Calculates the base-2 logarithm of x: `log, 2`x
real log2(int x);
/// Calculates the base-2 logarithm of x: `log, 2`x
real log2(uint x);
/// Calculates the base-2 logarithm of x: `log, 2`x
real log2(long x);
/// Calculates the base-2 logarithm of x: `log, 2`x
real log2(ulong x);

/// Extracts the exponent of x as a signed integral value.
real logb(real x);

/// Extracts the exponent of x as a signed integral value.
double logb(double x);

/// Extracts the exponent of x as a signed integral value.
float logb(float x);

/// Efficiently calculates x * 2`n`.
real scalbn(real x, int n);

/// Efficiently calculates x * 2`n`.
double scalbn(double x, int n);

/// Efficiently calculates x * 2`n`.
float scalbn(float x, int n);
