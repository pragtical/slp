using System.Numerics;

/// <summary>Use `BFloat16` from `System.Numerics.BFloat16`.</summary>
public struct BFloat16 {

  /// <summary>Access the `BFloat16` property `BFloat16.E`.</summary>
  public static BFloat16 E { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.Epsilon`.</summary>
  public static BFloat16 Epsilon { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.MaxValue`.</summary>
  public static BFloat16 MaxValue { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.MinValue`.</summary>
  public static BFloat16 MinValue { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.MultiplicativeIdentity`.</summary>
  public static BFloat16 MultiplicativeIdentity { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.NaN`.</summary>
  public static BFloat16 NaN { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.NegativeInfinity`.</summary>
  public static BFloat16 NegativeInfinity { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.NegativeOne`.</summary>
  public static BFloat16 NegativeOne { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.NegativeZero`.</summary>
  public static BFloat16 NegativeZero { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.One`.</summary>
  public static BFloat16 One { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.Pi`.</summary>
  public static BFloat16 Pi { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.PositiveInfinity`.</summary>
  public static BFloat16 PositiveInfinity { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.Tau`.</summary>
  public static BFloat16 Tau { get; }

  /// <summary>Access the `BFloat16` property `BFloat16.Zero`.</summary>
  public static BFloat16 Zero { get; }

  /// <summary>Call `BFloat16.Abs(value)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Abs(BFloat16 value);

  /// <summary>Call `BFloat16.Acos(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Acos(BFloat16 x);

  /// <summary>Call `BFloat16.Acosh(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Acosh(BFloat16 x);

  /// <summary>Call `BFloat16.AcosPi(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 AcosPi(BFloat16 x);

  /// <summary>Call `BFloat16.Asin(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Asin(BFloat16 x);

  /// <summary>Call `BFloat16.Asinh(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Asinh(BFloat16 x);

  /// <summary>Call `BFloat16.AsinPi(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 AsinPi(BFloat16 x);

  /// <summary>Call `BFloat16.Atan(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Atan(BFloat16 x);

  /// <summary>Call `BFloat16.Atan2(y, x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Atan2(BFloat16 y, BFloat16 x);

  /// <summary>Call `BFloat16.Atan2Pi(y, x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Atan2Pi(BFloat16 y, BFloat16 x);

  /// <summary>Call `BFloat16.Atanh(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Atanh(BFloat16 x);

  /// <summary>Call `BFloat16.AtanPi(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 AtanPi(BFloat16 x);

  /// <summary>Call `BFloat16.BitDecrement(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 BitDecrement(BFloat16 x);

  /// <summary>Call `BFloat16.BitIncrement(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 BitIncrement(BFloat16 x);

  /// <summary>Call `BFloat16.Cbrt(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Cbrt(BFloat16 x);

  /// <summary>Call `BFloat16.Ceiling(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Ceiling(BFloat16 x);

  /// <summary>Call `BFloat16.Clamp(value, min, max)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Clamp(BFloat16 value, BFloat16 min, BFloat16 max);

  /// <summary>Call `CompareTo(other)` to obtain a `int` value.</summary>
  public int CompareTo(BFloat16 other);

  /// <summary>Call `CompareTo(obj)` to obtain a `int` value.</summary>
  public int CompareTo(object obj);

  /// <summary>Call `BFloat16.CopySign(value, sign)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 CopySign(BFloat16 value, BFloat16 sign);

  /// <summary>Call `BFloat16.Cos(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Cos(BFloat16 x);

  /// <summary>Call `BFloat16.Cosh(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Cosh(BFloat16 x);

  /// <summary>Call `BFloat16.CosPi(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 CosPi(BFloat16 x);

  /// <summary>Call `BFloat16.CreateChecked(value)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 CreateChecked<TOther>(TOther value);

  /// <summary>Call `BFloat16.CreateSaturating(value)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 CreateSaturating<TOther>(TOther value);

  /// <summary>Call `BFloat16.CreateTruncating(value)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 CreateTruncating<TOther>(TOther value);

  /// <summary>Call `BFloat16.DegreesToRadians(degrees)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 DegreesToRadians(BFloat16 degrees);

  /// <summary>Call `Equals(other)` to obtain a `bool` value.</summary>
  public bool Equals(BFloat16 other);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `BFloat16.Exp(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Exp(BFloat16 x);

  /// <summary>Call `BFloat16.Exp10(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Exp10(BFloat16 x);

  /// <summary>Call `BFloat16.Exp10M1(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Exp10M1(BFloat16 x);

  /// <summary>Call `BFloat16.Exp2(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Exp2(BFloat16 x);

  /// <summary>Call `BFloat16.Exp2M1(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Exp2M1(BFloat16 x);

  /// <summary>Call `BFloat16.ExpM1(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 ExpM1(BFloat16 x);

  /// <summary>Call `BFloat16.Floor(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Floor(BFloat16 x);

  /// <summary>Call `BFloat16.FusedMultiplyAdd(left, right, addend)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 FusedMultiplyAdd(BFloat16 left, BFloat16 right, BFloat16 addend);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `BFloat16.Hypot(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Hypot(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.Ieee754Remainder(left, right)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Ieee754Remainder(BFloat16 left, BFloat16 right);

  /// <summary>Call `BFloat16.ILogB(x)` to obtain a `int` value.</summary>
  public static int ILogB(BFloat16 x);

  /// <summary>Call `BFloat16.IsEvenInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsEvenInteger(BFloat16 value);

  /// <summary>Call `BFloat16.IsFinite(value)` to obtain a `bool` value.</summary>
  public static bool IsFinite(BFloat16 value);

  /// <summary>Call `BFloat16.IsInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsInfinity(BFloat16 value);

  /// <summary>Call `BFloat16.IsInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsInteger(BFloat16 value);

  /// <summary>Call `BFloat16.IsNaN(value)` to obtain a `bool` value.</summary>
  public static bool IsNaN(BFloat16 value);

  /// <summary>Call `BFloat16.IsNegative(value)` to obtain a `bool` value.</summary>
  public static bool IsNegative(BFloat16 value);

  /// <summary>Call `BFloat16.IsNegativeInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsNegativeInfinity(BFloat16 value);

  /// <summary>Call `BFloat16.IsNormal(value)` to obtain a `bool` value.</summary>
  public static bool IsNormal(BFloat16 value);

  /// <summary>Call `BFloat16.IsOddInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsOddInteger(BFloat16 value);

  /// <summary>Call `BFloat16.IsPositive(value)` to obtain a `bool` value.</summary>
  public static bool IsPositive(BFloat16 value);

  /// <summary>Call `BFloat16.IsPositiveInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsPositiveInfinity(BFloat16 value);

  /// <summary>Call `BFloat16.IsPow2(value)` to obtain a `bool` value.</summary>
  public static bool IsPow2(BFloat16 value);

  /// <summary>Call `BFloat16.IsRealNumber(value)` to obtain a `bool` value.</summary>
  public static bool IsRealNumber(BFloat16 value);

  /// <summary>Call `BFloat16.IsSubnormal(value)` to obtain a `bool` value.</summary>
  public static bool IsSubnormal(BFloat16 value);

  /// <summary>Call `BFloat16.IsZero(value)` to obtain a `bool` value.</summary>
  public static bool IsZero(BFloat16 value);

  /// <summary>Call `BFloat16.Lerp(value1, value2, amount)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Lerp(BFloat16 value1, BFloat16 value2, BFloat16 amount);

  /// <summary>Call `BFloat16.Log(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Log(BFloat16 x);

  /// <summary>Call `BFloat16.Log(x, newBase)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Log(BFloat16 x, BFloat16 newBase);

  /// <summary>Call `BFloat16.Log10(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Log10(BFloat16 x);

  /// <summary>Call `BFloat16.Log10P1(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Log10P1(BFloat16 x);

  /// <summary>Call `BFloat16.Log2(value)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Log2(BFloat16 value);

  /// <summary>Call `BFloat16.Log2P1(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Log2P1(BFloat16 x);

  /// <summary>Call `BFloat16.LogP1(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 LogP1(BFloat16 x);

  /// <summary>Call `BFloat16.Max(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Max(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.MaxMagnitude(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 MaxMagnitude(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.MaxMagnitudeNumber(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 MaxMagnitudeNumber(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.MaxNumber(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 MaxNumber(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.Min(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Min(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.MinMagnitude(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 MinMagnitude(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.MinMagnitudeNumber(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 MinMagnitudeNumber(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.MinNumber(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 MinNumber(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.Parse(utf8Text, style, provider)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Call `BFloat16.Parse(utf8Text, provider)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Call `BFloat16.Parse(s, style, provider)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Parse(ReadOnlySpan<char> s, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Call `BFloat16.Parse(s, provider)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Call `BFloat16.Parse(s)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Parse(string s);

  /// <summary>Call `BFloat16.Parse(s, style)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Parse(string s, NumberStyles style);

  /// <summary>Call `BFloat16.Parse(s, style, provider)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Parse(string s, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Call `BFloat16.Parse(s, provider)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Parse(string s, IFormatProvider provider);

  /// <summary>Call `BFloat16.Pow(x, y)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Pow(BFloat16 x, BFloat16 y);

  /// <summary>Call `BFloat16.RadiansToDegrees(radians)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 RadiansToDegrees(BFloat16 radians);

  /// <summary>Call `BFloat16.ReciprocalEstimate(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 ReciprocalEstimate(BFloat16 x);

  /// <summary>Call `BFloat16.ReciprocalSqrtEstimate(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 ReciprocalSqrtEstimate(BFloat16 x);

  /// <summary>Call `BFloat16.RootN(x, n)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 RootN(BFloat16 x, int n);

  /// <summary>Call `BFloat16.Round(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Round(BFloat16 x);

  /// <summary>Call `BFloat16.Round(x, digits)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Round(BFloat16 x, int digits);

  /// <summary>Call `BFloat16.Round(x, digits, mode)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Round(BFloat16 x, int digits, MidpointRounding mode);

  /// <summary>Call `BFloat16.Round(x, mode)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Round(BFloat16 x, MidpointRounding mode);

  /// <summary>Call `BFloat16.ScaleB(x, n)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 ScaleB(BFloat16 x, int n);

  /// <summary>Call `BFloat16.Sign(value)` to obtain a `int` value.</summary>
  public static int Sign(BFloat16 value);

  /// <summary>Call `BFloat16.Sin(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Sin(BFloat16 x);

  /// <summary>Call `BFloat16.SinCos(x)` to obtain a `ValueTuple&lt;BFloat16,BFloat16&gt;` value.</summary>
  public static ValueTuple<BFloat16,BFloat16> SinCos(BFloat16 x);

  /// <summary>Call `BFloat16.SinCosPi(x)` to obtain a `ValueTuple&lt;BFloat16,BFloat16&gt;` value.</summary>
  public static ValueTuple<BFloat16,BFloat16> SinCosPi(BFloat16 x);

  /// <summary>Call `BFloat16.Sinh(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Sinh(BFloat16 x);

  /// <summary>Call `BFloat16.SinPi(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 SinPi(BFloat16 x);

  /// <summary>Call `BFloat16.Sqrt(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Sqrt(BFloat16 x);

  /// <summary>Call `BFloat16.Tan(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Tan(BFloat16 x);

  /// <summary>Call `BFloat16.Tanh(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Tanh(BFloat16 x);

  /// <summary>Call `BFloat16.TanPi(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 TanPi(BFloat16 x);

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();

  /// <summary>Call `ToString(provider)` to obtain a `string` value.</summary>
  public string ToString(IFormatProvider provider);

  /// <summary>Call `ToString(format)` to obtain a `string` value.</summary>
  public string ToString(string format);

  /// <summary>Call `ToString(format, provider)` to obtain a `string` value.</summary>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Call `BFloat16.Truncate(x)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 Truncate(BFloat16 x);

  /// <summary>Call `TryFormat(utf8Destination, bytesWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `TryFormat(destination, charsWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `BFloat16.TryParse(utf8Text, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out BFloat16 result);

  /// <summary>Call `BFloat16.TryParse(utf8Text, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out BFloat16 result);

  /// <summary>Call `BFloat16.TryParse(utf8Text, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out BFloat16 result);

  /// <summary>Call `BFloat16.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out BFloat16 result);

  /// <summary>Call `BFloat16.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out BFloat16 result);

  /// <summary>Call `BFloat16.TryParse(s, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, out BFloat16 result);

  /// <summary>Call `BFloat16.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out BFloat16 result);

  /// <summary>Call `BFloat16.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, IFormatProvider provider, out BFloat16 result);

  /// <summary>Call `BFloat16.TryParse(s, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, out BFloat16 result);

  /// <summary>Call `BFloat16.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out BFloat16 result, out int charsConsumed);

  /// <summary>Call `BFloat16.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out BFloat16 result, out int bytesConsumed);

  /// <summary>Call `BFloat16.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out BFloat16 result, out int charsConsumed);
}
