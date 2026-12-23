import std.complex;

/// Helper function that returns a complex number with the specified real and imaginary parts.
auto complex(R : double)(const R re);

/// Helper function that returns a complex number with the specified real and imaginary parts.
auto complex(R : double, I : double)(const R re, const I im);

/// A complex number parametrised by a type `T`, which must be either `float`, `double` or `real`.
struct Complex(T);

/// Calculates the absolute value (or modulus) of a complex number.
T abs(T)(Complex!T z);

/// Params: z = A complex number. x = A real number. Returns: The squared modulus of `z`. For genericity, if called on a real number, returns its square.
T sqAbs(T)(Complex!T z);

/// Params: z = A complex number. x = A real number. Returns: The squared modulus of `z`. For genericity, if called on a real number, returns its square.
T sqAbs(T)(const T x);

/// Params: z = A complex number. Returns: The argument (or phase) of `z`.
T arg(T)(Complex!T z);

/// Extracts the norm of a complex number. Params: z = A complex number Returns: The squared magnitude of `z`.
T norm(T)(Complex!T z);
