using System.Numerics;

/// <summary>Represents a complex number.</summary>
public struct Complex {

  /// <summary>Returns a new `System.Numerics.Complex` instance with a real number equal to zero and an imaginary number equal to one.</summary>
  public static Complex ImaginaryOne;

  /// <summary>Represents infinity as a complex number.</summary>
  public static Complex Infinity;

  /// <summary>Represents a complex instance that is not a number (NaN).</summary>
  public static Complex NaN;

  /// <summary>Returns a new `System.Numerics.Complex` instance with a real number equal to one and an imaginary number equal to zero.</summary>
  public static Complex One;

  /// <summary>Returns a new `System.Numerics.Complex` instance with a real number equal to zero and an imaginary number equal to zero.</summary>
  public static Complex Zero;

  /// <summary>Gets the imaginary component of the current `System.Numerics.Complex` object.</summary>
  /// <returns>The imaginary component of a complex number.</returns>
  public double Imaginary { get; }

  /// <summary>Gets the magnitude (or absolute value) of a complex number.</summary>
  /// <returns>The magnitude of the current instance.</returns>
  public double Magnitude { get; }

  /// <summary>Gets the phase of a complex number.</summary>
  /// <returns>The phase of a complex number, in radians.</returns>
  public double Phase { get; }

  /// <summary>Gets the real component of the current `System.Numerics.Complex` object.</summary>
  /// <returns>The real component of a complex number.</returns>
  public double Real { get; }

  /// <summary>Initializes a new instance of the `System.Numerics.Complex` structure using the specified real and imaginary values.</summary>
  /// <param name="real">The real part of the complex number.</param>
  /// <param name="imaginary">The imaginary part of the complex number.</param>
  public Complex(double real, double imaginary);

  /// <summary>Gets the absolute value (or magnitude) of a complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The absolute value of `value`.</returns>
  public static double Abs(Complex value);

  /// <summary>Returns the angle that is the arc cosine of the specified complex number.</summary>
  /// <param name="value">A complex number that represents a cosine.</param>
  /// <returns>The angle, measured in radians, which is the arc cosine of `value`.</returns>
  public static Complex Acos(Complex value);

  /// <summary>Adds a double-precision real number to a complex number and returns the result.</summary>
  /// <param name="left">The double-precision real value to add.</param>
  /// <param name="right">The complex value to add.</param>
  /// <returns>The sum of `left` and `right`.</returns>
  public static Complex Add(double left, Complex right);

  /// <summary>Adds a complex number to a double-precision real number and returns the result.</summary>
  /// <param name="left">The complex value to add.</param>
  /// <param name="right">The double-precision real value to add.</param>
  /// <returns>The sum of `left` and `right`.</returns>
  public static Complex Add(Complex left, double right);

  /// <summary>Adds two complex numbers and returns the result.</summary>
  /// <param name="left">The first complex number to add.</param>
  /// <param name="right">The second complex number to add.</param>
  /// <returns>The sum of `left` and `right`.</returns>
  public static Complex Add(Complex left, Complex right);

  /// <summary>Returns the angle that is the arc sine of the specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The angle that is the arc sine of `value`.</returns>
  public static Complex Asin(Complex value);

  /// <summary>Returns the angle that is the arc tangent of the specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The angle that is the arc tangent of `value`.</returns>
  public static Complex Atan(Complex value);

  /// <summary>Computes the conjugate of a complex number and returns the result.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The conjugate of `value`.</returns>
  public static Complex Conjugate(Complex value);

  /// <summary>Returns the cosine of the specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The cosine of `value`.</returns>
  public static Complex Cos(Complex value);

  /// <summary>Returns the hyperbolic cosine of the specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The hyperbolic cosine of `value`.</returns>
  public static Complex Cosh(Complex value);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static Complex CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static Complex CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static Complex CreateTruncating<TOther>(TOther value);

  /// <summary>Divides one double-precision real number by a complex number and returns the result.</summary>
  /// <param name="dividend">The double-precision real number to be divided.</param>
  /// <param name="divisor">The complex number to divide by.</param>
  /// <returns>The quotient of the division.</returns>
  public static Complex Divide(double dividend, Complex divisor);

  /// <summary>Divides one complex number by a double-precision real number and returns the result.</summary>
  /// <param name="dividend">The complex number to be divided.</param>
  /// <param name="divisor">The double-precision real number to divide by.</param>
  /// <returns>The quotient of the division.</returns>
  public static Complex Divide(Complex dividend, double divisor);

  /// <summary>Divides one complex number by another and returns the result.</summary>
  /// <param name="dividend">The complex number to be divided.</param>
  /// <param name="divisor">The complex number to divide by.</param>
  /// <returns>The quotient of the division.</returns>
  public static Complex Divide(Complex dividend, Complex divisor);

  /// <summary>Returns a value that indicates whether the current instance and a specified complex number have the same value.</summary>
  /// <param name="value">The complex number to compare.</param>
  /// <returns>`true` if this complex number and `value` have the same value; otherwise, `false`.</returns>
  public bool Equals(Complex value);

  /// <summary>Returns a value that indicates whether the current instance and a specified object have the same value.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if the `obj` parameter is a `System.Numerics.Complex` object or a type capable of implicit conversion to a `System.Numerics.Complex` object, and its value is equal to the current `System.Numerics.Complex` object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns `e` raised to the power specified by a complex number.</summary>
  /// <param name="value">A complex number that specifies a power.</param>
  /// <returns>The number `e` raised to the power `value`.</returns>
  public static Complex Exp(Complex value);

  /// <summary>Creates a complex number from a point's polar coordinates.</summary>
  /// <param name="magnitude">The magnitude, which is the distance from the origin (the intersection of the x-axis and the y-axis) to the number.</param>
  /// <param name="phase">The phase, which is the angle from the line to the horizontal axis, measured in radians.</param>
  /// <returns>A complex number.</returns>
  public static Complex FromPolarCoordinates(double magnitude, double phase);

  /// <summary>Returns the hash code for the current `System.Numerics.Complex` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Determines if a value represents a complex value.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a complex number; otherwise, `false`.</returns>
  public static bool IsComplexNumber(Complex value);

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(Complex value);

  /// <summary>Determines whether the specified complex number is finite.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>`true` if both, the real and imaginary parts are finite (zero, subnormal or normal); otherwise, `false`.</returns>
  public static bool IsFinite(Complex value);

  /// <summary>Determines if a value represents an imaginary number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an imaginary number; otherwise, `false`.</returns>
  public static bool IsImaginaryNumber(Complex value);

  /// <summary>Returns a value indicating whether the specified complex number evaluates to infinity.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>`true` if either, the real or imaginary part are `System.Double.PositiveInfinity` or `System.Double.NegativeInfinity`; otherwise, `false`.</returns>
  public static bool IsInfinity(Complex value);

  /// <summary>Determines if a value represents an integral value.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an integer; otherwise, `false`.</returns>
  public static bool IsInteger(Complex value);

  /// <summary>Returns a value that indicates whether the specified complex instance is not a number (NaN).</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>`true` if the specified value is not finite or infinite; otherwise, `false`.</returns>
  public static bool IsNaN(Complex value);

  /// <summary>Determines if a value is negative.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is negative; otherwise, `false`.</returns>
  public static bool IsNegative(Complex value);

  /// <summary>Determines if a value is negative infinity.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is negative infinity; otherwise, `false`.</returns>
  public static bool IsNegativeInfinity(Complex value);

  /// <summary>Determines if a value is normal.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is normal; otherwise, `false`.</returns>
  public static bool IsNormal(Complex value);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(Complex value);

  /// <summary>Determines if a value is positive.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is positive; otherwise, `false`.</returns>
  public static bool IsPositive(Complex value);

  /// <summary>Determines if a value is positive infinity.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is positive infinity; otherwise, `false`.</returns>
  public static bool IsPositiveInfinity(Complex value);

  /// <summary>Determines if a value represents a real number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a real number; otherwise, `false`.</returns>
  public static bool IsRealNumber(Complex value);

  /// <summary>Determines if a value is subnormal.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is subnormal; otherwise, `false`.</returns>
  public static bool IsSubnormal(Complex value);

  /// <summary>Returns the natural (base `e`) logarithm of a specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The natural (base `e`) logarithm of `value`.</returns>
  public static Complex Log(Complex value);

  /// <summary>Returns the logarithm of a specified complex number in a specified base.</summary>
  /// <param name="value">A complex number.</param>
  /// <param name="baseValue">The base of the logarithm.</param>
  /// <returns>The logarithm of `value` in base `baseValue`.</returns>
  public static Complex Log(Complex value, double baseValue);

  /// <summary>Returns the base-10 logarithm of a specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The base-10 logarithm of `value`.</returns>
  public static Complex Log10(Complex value);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static Complex MaxMagnitude(Complex x, Complex y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static Complex MinMagnitude(Complex x, Complex y);

  /// <summary>Returns the product of a double-precision real number and a complex number.</summary>
  /// <param name="left">The double-precision real number to multiply.</param>
  /// <param name="right">The complex number to multiply.</param>
  /// <returns>The product of the `left` and `right` parameters.</returns>
  public static Complex Multiply(double left, Complex right);

  /// <summary>Returns the product of a complex number and a double-precision real number.</summary>
  /// <param name="left">The complex number to multiply.</param>
  /// <param name="right">The double-precision real number to multiply.</param>
  /// <returns>The product of the `left` and `right` parameters.</returns>
  public static Complex Multiply(Complex left, double right);

  /// <summary>Returns the product of two complex numbers.</summary>
  /// <param name="left">The first complex number to multiply.</param>
  /// <param name="right">The second complex number to multiply.</param>
  /// <returns>The product of the `left` and `right` parameters.</returns>
  public static Complex Multiply(Complex left, Complex right);

  /// <summary>Returns the additive inverse of a specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The result of the `System.Numerics.Complex.Real` and `System.Numerics.Complex.Imaginary` components of the `value` parameter multiplied by -1.</returns>
  public static Complex Negate(Complex value);

  /// <summary>Call `Complex.Parse(utf8Text, style, provider)` to obtain a `Complex` value.</summary>
  public static Complex Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider);

  /// <summary>Call `Complex.Parse(utf8Text, provider)` to obtain a `Complex` value.</summary>
  public static Complex Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `s`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static Complex Parse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static Complex Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Parses a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `s`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static Complex Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Parses a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static Complex Parse(string s, IFormatProvider provider);

  /// <summary>Returns a specified complex number raised to a power specified by a double-precision floating-point number.</summary>
  /// <param name="value">A complex number to be raised to a power.</param>
  /// <param name="power">A double-precision floating-point number that specifies a power.</param>
  /// <returns>The complex number `value` raised to the power `power`.</returns>
  public static Complex Pow(Complex value, double power);

  /// <summary>Returns a specified complex number raised to a power specified by a complex number.</summary>
  /// <param name="value">A complex number to be raised to a power.</param>
  /// <param name="power">A complex number that specifies a power.</param>
  /// <returns>The complex number `value` raised to the power `power`.</returns>
  public static Complex Pow(Complex value, Complex power);

  /// <summary>Returns the multiplicative inverse of a complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The reciprocal of `value`.</returns>
  public static Complex Reciprocal(Complex value);

  /// <summary>Returns the sine of the specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The sine of `value`.</returns>
  public static Complex Sin(Complex value);

  /// <summary>Returns the hyperbolic sine of the specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The hyperbolic sine of `value`.</returns>
  public static Complex Sinh(Complex value);

  /// <summary>Returns the square root of a specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The square root of `value`.</returns>
  public static Complex Sqrt(Complex value);

  /// <summary>Subtracts one complex number from a double-precision real number and returns the result.</summary>
  /// <param name="left">The double-precision real value to subtract from (the minuend).</param>
  /// <param name="right">The complex value to subtract (the subtrahend).</param>
  /// <returns>The result of subtracting `right` from `left`, as a complex number.</returns>
  public static Complex Subtract(double left, Complex right);

  /// <summary>Subtracts one double-precision real number from a complex number and returns the result.</summary>
  /// <param name="left">The complex value to subtract from (the minuend).</param>
  /// <param name="right">The double-precision real value to subtract (the subtrahend).</param>
  /// <returns>The result of subtracting `right` from `left`, as a complex number.</returns>
  public static Complex Subtract(Complex left, double right);

  /// <summary>Subtracts one complex number from another and returns the result.</summary>
  /// <param name="left">The value to subtract from (the minuend).</param>
  /// <param name="right">The value to subtract (the subtrahend).</param>
  /// <returns>The result of subtracting `right` from `left`.</returns>
  public static Complex Subtract(Complex left, Complex right);

  /// <summary>Returns the tangent of the specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The tangent of `value`.</returns>
  public static Complex Tan(Complex value);

  /// <summary>Returns the hyperbolic tangent of the specified complex number.</summary>
  /// <param name="value">A complex number.</param>
  /// <returns>The hyperbolic tangent of `value`.</returns>
  public static Complex Tanh(Complex value);

  /// <summary>Converts the value of the current complex number to its equivalent string representation in Cartesian form.</summary>
  /// <returns>The string representation of the current instance in Cartesian form.</returns>
  public string ToString();

  /// <summary>Converts the value of the current complex number to its equivalent string representation in Cartesian form by using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the current instance in Cartesian form, as specified by `provider`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the value of the current complex number to its equivalent string representation in Cartesian form by using the specified format for its real and imaginary parts.</summary>
  /// <param name="format">A standard or custom numeric format string.</param>
  /// <exception cref="T:System.FormatException">`format` is not a valid format string.</exception>
  /// <returns>The string representation of the current instance in Cartesian form.</returns>
  public string ToString(string format);

  /// <summary>Converts the value of the current complex number to its equivalent string representation in Cartesian form by using the specified format and culture-specific format information for its real and imaginary parts.</summary>
  /// <param name="format">A standard or custom numeric format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`format` is not a valid format string.</exception>
  /// <returns>The string representation of the current instance in Cartesian form, as specified by `format` and `provider`.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `Complex.TryParse(utf8Text, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out Complex result);

  /// <summary>Call `Complex.TryParse(utf8Text, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out Complex result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `s`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">On return, contains the result of succesfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Complex result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out Complex result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `s`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">On return, contains the result of succesfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out Complex result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out Complex result);

  /// <summary>Call `Complex.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out Complex result, out int charsConsumed);

  /// <summary>Call `Complex.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out Complex result, out int bytesConsumed);

  /// <summary>Call `Complex.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Complex result, out int charsConsumed);
}
