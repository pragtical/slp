using System.Numerics;

/// <summary>Use `Decimal128` from `System.Numerics.Decimal128`.</summary>
public struct Decimal128 {

  /// <summary>Access the `Decimal128` property `Decimal128.E`.</summary>
  public static Decimal128 E { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.Epsilon`.</summary>
  public static Decimal128 Epsilon { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.MaxValue`.</summary>
  public static Decimal128 MaxValue { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.MinValue`.</summary>
  public static Decimal128 MinValue { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.NaN`.</summary>
  public static Decimal128 NaN { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.NegativeInfinity`.</summary>
  public static Decimal128 NegativeInfinity { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.NegativeOne`.</summary>
  public static Decimal128 NegativeOne { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.NegativeZero`.</summary>
  public static Decimal128 NegativeZero { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.One`.</summary>
  public static Decimal128 One { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.Pi`.</summary>
  public static Decimal128 Pi { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.PositiveInfinity`.</summary>
  public static Decimal128 PositiveInfinity { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.Tau`.</summary>
  public static Decimal128 Tau { get; }

  /// <summary>Access the `Decimal128` property `Decimal128.Zero`.</summary>
  public static Decimal128 Zero { get; }

  /// <summary>Call `Decimal128.Abs(value)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Abs(Decimal128 value);

  /// <summary>Call `Decimal128.Acos(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Acos(Decimal128 x);

  /// <summary>Call `Decimal128.AcosPi(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 AcosPi(Decimal128 x);

  /// <summary>Call `Decimal128.Acosh(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Acosh(Decimal128 x);

  /// <summary>Call `Decimal128.Asin(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Asin(Decimal128 x);

  /// <summary>Call `Decimal128.AsinPi(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 AsinPi(Decimal128 x);

  /// <summary>Call `Decimal128.Asinh(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Asinh(Decimal128 x);

  /// <summary>Call `Decimal128.Atan(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Atan(Decimal128 x);

  /// <summary>Call `Decimal128.Atan2(y, x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Atan2(Decimal128 y, Decimal128 x);

  /// <summary>Call `Decimal128.Atan2Pi(y, x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Atan2Pi(Decimal128 y, Decimal128 x);

  /// <summary>Call `Decimal128.AtanPi(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 AtanPi(Decimal128 x);

  /// <summary>Call `Decimal128.Atanh(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Atanh(Decimal128 x);

  /// <summary>Call `Decimal128.BitDecrement(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 BitDecrement(Decimal128 x);

  /// <summary>Call `Decimal128.BitIncrement(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 BitIncrement(Decimal128 x);

  /// <summary>Call `Decimal128.Cbrt(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Cbrt(Decimal128 x);

  /// <summary>Call `Decimal128.Ceiling(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Ceiling(Decimal128 x);

  /// <summary>Call `Decimal128.Clamp(value, min, max)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Clamp(Decimal128 value, Decimal128 min, Decimal128 max);

  /// <summary>Call `Decimal128.ClampNative(value, min, max)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 ClampNative(Decimal128 value, Decimal128 min, Decimal128 max);

  /// <summary>Call `CompareTo(other)` to obtain a `int` value.</summary>
  public int CompareTo(Decimal128 other);

  /// <summary>Call `CompareTo(value)` to obtain a `int` value.</summary>
  public int CompareTo(object value);

  /// <summary>Call `Decimal128.ConvertToIntegerNative(value)` to obtain a `TInteger` value.</summary>
  public static TInteger ConvertToIntegerNative<TInteger>(Decimal128 value);

  /// <summary>Call `Decimal128.ConvertToInteger(value)` to obtain a `TInteger` value.</summary>
  public static TInteger ConvertToInteger<TInteger>(Decimal128 value);

  /// <summary>Call `Decimal128.CopySign(value, sign)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 CopySign(Decimal128 value, Decimal128 sign);

  /// <summary>Call `Decimal128.Cos(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Cos(Decimal128 x);

  /// <summary>Call `Decimal128.CosPi(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 CosPi(Decimal128 x);

  /// <summary>Call `Decimal128.Cosh(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Cosh(Decimal128 x);

  /// <summary>Call `Decimal128.CreateChecked(value)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 CreateChecked<TOther>(TOther value);

  /// <summary>Call `Decimal128.CreateSaturating(value)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 CreateSaturating<TOther>(TOther value);

  /// <summary>Call `Decimal128.CreateTruncating(value)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 CreateTruncating<TOther>(TOther value);

  /// <summary>Call `Decimal128.DecodeBinary(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 DecodeBinary(UInt128 x);

  /// <summary>Call `Decimal128.DecodeDecimal(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 DecodeDecimal(UInt128 x);

  /// <summary>Call `Decimal128.DegreesToRadians(degrees)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 DegreesToRadians(Decimal128 degrees);

  /// <summary>Call `Decimal128.EncodeBinary(x)` to obtain a `UInt128` value.</summary>
  public static UInt128 EncodeBinary(Decimal128 x);

  /// <summary>Call `Decimal128.EncodeDecimal(x)` to obtain a `UInt128` value.</summary>
  public static UInt128 EncodeDecimal(Decimal128 x);

  /// <summary>Call `Equals(other)` to obtain a `bool` value.</summary>
  public bool Equals(Decimal128 other);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `Decimal128.Exp(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Exp(Decimal128 x);

  /// <summary>Call `Decimal128.Exp10(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Exp10(Decimal128 x);

  /// <summary>Call `Decimal128.Exp10M1(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Exp10M1(Decimal128 x);

  /// <summary>Call `Decimal128.Exp2(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Exp2(Decimal128 x);

  /// <summary>Call `Decimal128.Exp2M1(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Exp2M1(Decimal128 x);

  /// <summary>Call `Decimal128.ExpM1(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 ExpM1(Decimal128 x);

  /// <summary>Call `Decimal128.Floor(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Floor(Decimal128 x);

  /// <summary>Call `Decimal128.FusedMultiplyAdd(left, right, addend)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 FusedMultiplyAdd(Decimal128 left, Decimal128 right, Decimal128 addend);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `Decimal128.GetQuantum(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 GetQuantum(Decimal128 x);

  /// <summary>Call `Decimal128.HaveSameQuantum(x, y)` to obtain a `bool` value.</summary>
  public static bool HaveSameQuantum(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.Hypot(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Hypot(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.ILogB(x)` to obtain a `int` value.</summary>
  public static int ILogB(Decimal128 x);

  /// <summary>Call `Decimal128.Ieee754Remainder(left, right)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Ieee754Remainder(Decimal128 left, Decimal128 right);

  /// <summary>Call `Decimal128.IsEvenInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsEvenInteger(Decimal128 value);

  /// <summary>Call `Decimal128.IsFinite(value)` to obtain a `bool` value.</summary>
  public static bool IsFinite(Decimal128 value);

  /// <summary>Call `Decimal128.IsInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsInfinity(Decimal128 value);

  /// <summary>Call `Decimal128.IsInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsInteger(Decimal128 value);

  /// <summary>Call `Decimal128.IsNaN(value)` to obtain a `bool` value.</summary>
  public static bool IsNaN(Decimal128 value);

  /// <summary>Call `Decimal128.IsNegative(value)` to obtain a `bool` value.</summary>
  public static bool IsNegative(Decimal128 value);

  /// <summary>Call `Decimal128.IsNegativeInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsNegativeInfinity(Decimal128 value);

  /// <summary>Call `Decimal128.IsNormal(value)` to obtain a `bool` value.</summary>
  public static bool IsNormal(Decimal128 value);

  /// <summary>Call `Decimal128.IsOddInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsOddInteger(Decimal128 value);

  /// <summary>Call `Decimal128.IsPositive(value)` to obtain a `bool` value.</summary>
  public static bool IsPositive(Decimal128 value);

  /// <summary>Call `Decimal128.IsPositiveInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsPositiveInfinity(Decimal128 value);

  /// <summary>Call `Decimal128.IsRealNumber(value)` to obtain a `bool` value.</summary>
  public static bool IsRealNumber(Decimal128 value);

  /// <summary>Call `Decimal128.IsSubnormal(value)` to obtain a `bool` value.</summary>
  public static bool IsSubnormal(Decimal128 value);

  /// <summary>Call `Decimal128.Lerp(value1, value2, amount)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Lerp(Decimal128 value1, Decimal128 value2, Decimal128 amount);

  /// <summary>Call `Decimal128.Log(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Log(Decimal128 x);

  /// <summary>Call `Decimal128.Log(x, newBase)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Log(Decimal128 x, Decimal128 newBase);

  /// <summary>Call `Decimal128.Log10(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Log10(Decimal128 x);

  /// <summary>Call `Decimal128.Log10P1(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Log10P1(Decimal128 x);

  /// <summary>Call `Decimal128.Log2(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Log2(Decimal128 x);

  /// <summary>Call `Decimal128.Log2P1(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Log2P1(Decimal128 x);

  /// <summary>Call `Decimal128.LogP1(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 LogP1(Decimal128 x);

  /// <summary>Call `Decimal128.Max(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Max(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.MaxMagnitude(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 MaxMagnitude(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.MaxMagnitudeNumber(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 MaxMagnitudeNumber(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.MaxNative(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 MaxNative(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.MaxNumber(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 MaxNumber(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.Min(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Min(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.MinMagnitude(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 MinMagnitude(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.MinMagnitudeNumber(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 MinMagnitudeNumber(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.MinNative(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 MinNative(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.MinNumber(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 MinNumber(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.MultiplyAddEstimate(left, right, addend)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 MultiplyAddEstimate(Decimal128 left, Decimal128 right, Decimal128 addend);

  /// <summary>Call `Decimal128.Parse(utf8Text, style, provider)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Call `Decimal128.Parse(utf8Text, provider)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Call `Decimal128.Parse(s, style, provider)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Parse(ReadOnlySpan<char> s, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Call `Decimal128.Parse(s, provider)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Call `Decimal128.Parse(s)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Parse(string s);

  /// <summary>Call `Decimal128.Parse(s, style)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Parse(string s, NumberStyles style);

  /// <summary>Call `Decimal128.Parse(s, style, provider)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Call `Decimal128.Parse(s, provider)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Parse(string s, IFormatProvider provider);

  /// <summary>Call `Decimal128.Pow(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Pow(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.Quantize(x, y)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Quantize(Decimal128 x, Decimal128 y);

  /// <summary>Call `Decimal128.RadiansToDegrees(radians)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 RadiansToDegrees(Decimal128 radians);

  /// <summary>Call `Decimal128.ReciprocalEstimate(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 ReciprocalEstimate(Decimal128 x);

  /// <summary>Call `Decimal128.ReciprocalSqrtEstimate(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 ReciprocalSqrtEstimate(Decimal128 x);

  /// <summary>Call `Decimal128.RootN(x, n)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 RootN(Decimal128 x, int n);

  /// <summary>Call `Decimal128.Round(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Round(Decimal128 x);

  /// <summary>Call `Decimal128.Round(x, digits)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Round(Decimal128 x, int digits);

  /// <summary>Call `Decimal128.Round(x, digits, mode)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Round(Decimal128 x, int digits, MidpointRounding mode);

  /// <summary>Call `Decimal128.Round(x, mode)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Round(Decimal128 x, MidpointRounding mode);

  /// <summary>Call `Decimal128.ScaleB(x, n)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 ScaleB(Decimal128 x, int n);

  /// <summary>Call `Decimal128.Sign(value)` to obtain a `int` value.</summary>
  public static int Sign(Decimal128 value);

  /// <summary>Call `Decimal128.Sin(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Sin(Decimal128 x);

  /// <summary>Call `Decimal128.SinCos(x)` to obtain a `ValueTuple&lt;Decimal128,Decimal128&gt;` value.</summary>
  public static ValueTuple<Decimal128,Decimal128> SinCos(Decimal128 x);

  /// <summary>Call `Decimal128.SinCosPi(x)` to obtain a `ValueTuple&lt;Decimal128,Decimal128&gt;` value.</summary>
  public static ValueTuple<Decimal128,Decimal128> SinCosPi(Decimal128 x);

  /// <summary>Call `Decimal128.SinPi(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 SinPi(Decimal128 x);

  /// <summary>Call `Decimal128.Sinh(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Sinh(Decimal128 x);

  /// <summary>Call `Decimal128.Sqrt(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Sqrt(Decimal128 x);

  /// <summary>Call `Decimal128.Tan(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Tan(Decimal128 x);

  /// <summary>Call `Decimal128.TanPi(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 TanPi(Decimal128 x);

  /// <summary>Call `Decimal128.Tanh(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Tanh(Decimal128 x);

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();

  /// <summary>Call `ToString(provider)` to obtain a `string` value.</summary>
  public string ToString(IFormatProvider provider);

  /// <summary>Call `ToString(format)` to obtain a `string` value.</summary>
  public string ToString(string format);

  /// <summary>Call `ToString(format, provider)` to obtain a `string` value.</summary>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Call `Decimal128.Truncate(x)` to obtain a `Decimal128` value.</summary>
  public static Decimal128 Truncate(Decimal128 x);

  /// <summary>Call `TryFormat(utf8Destination, bytesWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `TryFormat(destination, charsWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `Decimal128.TryParse(utf8Text, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out Decimal128 result);

  /// <summary>Call `Decimal128.TryParse(utf8Text, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out Decimal128 result);

  /// <summary>Call `Decimal128.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Decimal128 result);

  /// <summary>Call `Decimal128.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out Decimal128 result);

  /// <summary>Call `Decimal128.TryParse(s, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, out Decimal128 result);

  /// <summary>Call `Decimal128.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out Decimal128 result);

  /// <summary>Call `Decimal128.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, IFormatProvider provider, out Decimal128 result);

  /// <summary>Call `Decimal128.TryParse(s, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, out Decimal128 result);

  /// <summary>Call `Decimal128.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out Decimal128 result, out int bytesConsumed);

  /// <summary>Call `Decimal128.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Decimal128 result, out int charsConsumed);

  /// <summary>Call `Decimal128.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out Decimal128 result, out int charsConsumed);
}
