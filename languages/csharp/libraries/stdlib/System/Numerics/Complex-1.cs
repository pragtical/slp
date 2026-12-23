using System.Numerics;

/// <summary>Use `Complex` from `System.Numerics.Complex`1`.</summary>
public struct Complex<T> {

  /// <summary>Access the `Complex&lt;T&gt;` property `Complex.ImaginaryOne`.</summary>
  public static Complex<T> ImaginaryOne { get; }

  /// <summary>Access the `Complex&lt;T&gt;` property `Complex.Infinity`.</summary>
  public static Complex<T> Infinity { get; }

  /// <summary>Access the `Complex&lt;T&gt;` property `Complex.NaN`.</summary>
  public static Complex<T> NaN { get; }

  /// <summary>Access the `Complex&lt;T&gt;` property `Complex.One`.</summary>
  public static Complex<T> One { get; }

  /// <summary>Access the `Complex&lt;T&gt;` property `Complex.Zero`.</summary>
  public static Complex<T> Zero { get; }

  /// <summary>Access the `T` property `Complex.Imaginary`.</summary>
  public T Imaginary { get; }

  /// <summary>Access the `T` property `Complex.Real`.</summary>
  public T Real { get; }

  /// <summary>Call `new Complex(real, imaginary)`.</summary>
  public Complex(T real, T imaginary);

  /// <summary>Call `Complex.Abs(value)` to obtain a `T` value.</summary>
  public static T Abs(Complex<T> value);

  /// <summary>Call `Complex.Acos(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Acos(Complex<T> value);

  /// <summary>Call `Complex.Add(left, right)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Add(T left, Complex<T> right);

  /// <summary>Call `Complex.Add(left, right)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Add(Complex<T> left, T right);

  /// <summary>Call `Complex.Add(left, right)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Add(Complex<T> left, Complex<T> right);

  /// <summary>Call `Complex.Asin(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Asin(Complex<T> value);

  /// <summary>Call `Complex.Atan(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Atan(Complex<T> value);

  /// <summary>Call `Complex.Conjugate(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Conjugate(Complex<T> value);

  /// <summary>Call `Complex.Cos(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Cos(Complex<T> value);

  /// <summary>Call `Complex.Cosh(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Cosh(Complex<T> value);

  /// <summary>Call `Complex.CreateChecked(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> CreateChecked<TOther>(TOther value);

  /// <summary>Call `Complex.CreateSaturating(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> CreateSaturating<TOther>(TOther value);

  /// <summary>Call `Complex.CreateTruncating(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> CreateTruncating<TOther>(TOther value);

  /// <summary>Call `Complex.Divide(dividend, divisor)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Divide(T dividend, Complex<T> divisor);

  /// <summary>Call `Complex.Divide(dividend, divisor)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Divide(Complex<T> dividend, T divisor);

  /// <summary>Call `Complex.Divide(dividend, divisor)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Divide(Complex<T> dividend, Complex<T> divisor);

  /// <summary>Call `Equals(value)` to obtain a `bool` value.</summary>
  public bool Equals(Complex<T> value);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `Complex.Exp(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Exp(Complex<T> value);

  /// <summary>Call `Complex.FromPolarCoordinates(magnitude, phase)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> FromPolarCoordinates(T magnitude, T phase);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `GetMagnitude()` to obtain a `T` value.</summary>
  public T GetMagnitude();

  /// <summary>Call `GetPhase()` to obtain a `T` value.</summary>
  public T GetPhase();

  /// <summary>Call `Complex.IsComplexNumber(value)` to obtain a `bool` value.</summary>
  public static bool IsComplexNumber(Complex<T> value);

  /// <summary>Call `Complex.IsEvenInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsEvenInteger(Complex<T> value);

  /// <summary>Call `Complex.IsFinite(value)` to obtain a `bool` value.</summary>
  public static bool IsFinite(Complex<T> value);

  /// <summary>Call `Complex.IsImaginaryNumber(value)` to obtain a `bool` value.</summary>
  public static bool IsImaginaryNumber(Complex<T> value);

  /// <summary>Call `Complex.IsInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsInfinity(Complex<T> value);

  /// <summary>Call `Complex.IsInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsInteger(Complex<T> value);

  /// <summary>Call `Complex.IsNaN(value)` to obtain a `bool` value.</summary>
  public static bool IsNaN(Complex<T> value);

  /// <summary>Call `Complex.IsNegative(value)` to obtain a `bool` value.</summary>
  public static bool IsNegative(Complex<T> value);

  /// <summary>Call `Complex.IsNegativeInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsNegativeInfinity(Complex<T> value);

  /// <summary>Call `Complex.IsNormal(value)` to obtain a `bool` value.</summary>
  public static bool IsNormal(Complex<T> value);

  /// <summary>Call `Complex.IsOddInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsOddInteger(Complex<T> value);

  /// <summary>Call `Complex.IsPositive(value)` to obtain a `bool` value.</summary>
  public static bool IsPositive(Complex<T> value);

  /// <summary>Call `Complex.IsPositiveInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsPositiveInfinity(Complex<T> value);

  /// <summary>Call `Complex.IsRealNumber(value)` to obtain a `bool` value.</summary>
  public static bool IsRealNumber(Complex<T> value);

  /// <summary>Call `Complex.IsSubnormal(value)` to obtain a `bool` value.</summary>
  public static bool IsSubnormal(Complex<T> value);

  /// <summary>Call `Complex.Log(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Log(Complex<T> value);

  /// <summary>Call `Complex.Log(value, baseValue)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Log(Complex<T> value, T baseValue);

  /// <summary>Call `Complex.Log10(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Log10(Complex<T> value);

  /// <summary>Call `Complex.MaxMagnitude(x, y)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> MaxMagnitude(Complex<T> x, Complex<T> y);

  /// <summary>Call `Complex.MinMagnitude(x, y)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> MinMagnitude(Complex<T> x, Complex<T> y);

  /// <summary>Call `Complex.Multiply(left, right)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Multiply(T left, Complex<T> right);

  /// <summary>Call `Complex.Multiply(left, right)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Multiply(Complex<T> left, T right);

  /// <summary>Call `Complex.Multiply(left, right)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Multiply(Complex<T> left, Complex<T> right);

  /// <summary>Call `Complex.Negate(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Negate(Complex<T> value);

  /// <summary>Call `Complex.Parse(utf8Text, style, provider)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider);

  /// <summary>Call `Complex.Parse(utf8Text, provider)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Call `Complex.Parse(s, style, provider)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Parse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider);

  /// <summary>Call `Complex.Parse(s, provider)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Call `Complex.Parse(s, style, provider)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Call `Complex.Parse(s, provider)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Parse(string s, IFormatProvider provider);

  /// <summary>Call `Complex.Pow(value, power)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Pow(Complex<T> value, T power);

  /// <summary>Call `Complex.Pow(value, power)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Pow(Complex<T> value, Complex<T> power);

  /// <summary>Call `Complex.Reciprocal(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Reciprocal(Complex<T> value);

  /// <summary>Call `Complex.Sin(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Sin(Complex<T> value);

  /// <summary>Call `Complex.Sinh(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Sinh(Complex<T> value);

  /// <summary>Call `Complex.Sqrt(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Sqrt(Complex<T> value);

  /// <summary>Call `Complex.Subtract(left, right)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Subtract(T left, Complex<T> right);

  /// <summary>Call `Complex.Subtract(left, right)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Subtract(Complex<T> left, T right);

  /// <summary>Call `Complex.Subtract(left, right)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Subtract(Complex<T> left, Complex<T> right);

  /// <summary>Call `Complex.Tan(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Tan(Complex<T> value);

  /// <summary>Call `Complex.Tanh(value)` to obtain a `Complex&lt;T&gt;` value.</summary>
  public static Complex<T> Tanh(Complex<T> value);

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();

  /// <summary>Call `ToString(format)` to obtain a `string` value.</summary>
  public string ToString(string format);

  /// <summary>Call `ToString(provider)` to obtain a `string` value.</summary>
  public string ToString(IFormatProvider provider);

  /// <summary>Call `ToString(format, provider)` to obtain a `string` value.</summary>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Call `TryFormat(utf8Destination, bytesWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `TryFormat(destination, charsWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `Complex.TryParse(utf8Text, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out Complex<T> result);

  /// <summary>Call `Complex.TryParse(utf8Text, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out Complex<T> result);

  /// <summary>Call `Complex.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Complex<T> result);

  /// <summary>Call `Complex.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out Complex<T> result);

  /// <summary>Call `Complex.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out Complex<T> result);

  /// <summary>Call `Complex.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, IFormatProvider provider, out Complex<T> result);

  /// <summary>Call `Complex.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out Complex<T> result, out int charsConsumed);

  /// <summary>Call `Complex.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out Complex<T> result, out int bytesConsumed);

  /// <summary>Call `Complex.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Complex<T> result, out int charsConsumed);
}
