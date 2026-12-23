using System.Numerics;

/// <summary>Use `Decimal64` from `System.Numerics.Decimal64`.</summary>
public struct Decimal64 {

  /// <summary>Access the `Decimal64` property `Decimal64.E`.</summary>
  public static Decimal64 E { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.Epsilon`.</summary>
  public static Decimal64 Epsilon { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.MaxValue`.</summary>
  public static Decimal64 MaxValue { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.MinValue`.</summary>
  public static Decimal64 MinValue { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.NaN`.</summary>
  public static Decimal64 NaN { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.NegativeInfinity`.</summary>
  public static Decimal64 NegativeInfinity { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.NegativeOne`.</summary>
  public static Decimal64 NegativeOne { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.NegativeZero`.</summary>
  public static Decimal64 NegativeZero { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.One`.</summary>
  public static Decimal64 One { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.Pi`.</summary>
  public static Decimal64 Pi { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.PositiveInfinity`.</summary>
  public static Decimal64 PositiveInfinity { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.Tau`.</summary>
  public static Decimal64 Tau { get; }

  /// <summary>Access the `Decimal64` property `Decimal64.Zero`.</summary>
  public static Decimal64 Zero { get; }

  /// <summary>Call `Decimal64.Abs(value)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Abs(Decimal64 value);

  /// <summary>Call `Decimal64.Acos(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Acos(Decimal64 x);

  /// <summary>Call `Decimal64.AcosPi(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 AcosPi(Decimal64 x);

  /// <summary>Call `Decimal64.Acosh(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Acosh(Decimal64 x);

  /// <summary>Call `Decimal64.Asin(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Asin(Decimal64 x);

  /// <summary>Call `Decimal64.AsinPi(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 AsinPi(Decimal64 x);

  /// <summary>Call `Decimal64.Asinh(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Asinh(Decimal64 x);

  /// <summary>Call `Decimal64.Atan(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Atan(Decimal64 x);

  /// <summary>Call `Decimal64.Atan2(y, x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Atan2(Decimal64 y, Decimal64 x);

  /// <summary>Call `Decimal64.Atan2Pi(y, x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Atan2Pi(Decimal64 y, Decimal64 x);

  /// <summary>Call `Decimal64.AtanPi(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 AtanPi(Decimal64 x);

  /// <summary>Call `Decimal64.Atanh(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Atanh(Decimal64 x);

  /// <summary>Call `Decimal64.BitDecrement(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 BitDecrement(Decimal64 x);

  /// <summary>Call `Decimal64.BitIncrement(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 BitIncrement(Decimal64 x);

  /// <summary>Call `Decimal64.Cbrt(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Cbrt(Decimal64 x);

  /// <summary>Call `Decimal64.Ceiling(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Ceiling(Decimal64 x);

  /// <summary>Call `Decimal64.Clamp(value, min, max)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Clamp(Decimal64 value, Decimal64 min, Decimal64 max);

  /// <summary>Call `Decimal64.ClampNative(value, min, max)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 ClampNative(Decimal64 value, Decimal64 min, Decimal64 max);

  /// <summary>Call `CompareTo(other)` to obtain a `int` value.</summary>
  public int CompareTo(Decimal64 other);

  /// <summary>Call `CompareTo(value)` to obtain a `int` value.</summary>
  public int CompareTo(object value);

  /// <summary>Call `Decimal64.ConvertToIntegerNative(value)` to obtain a `TInteger` value.</summary>
  public static TInteger ConvertToIntegerNative<TInteger>(Decimal64 value);

  /// <summary>Call `Decimal64.ConvertToInteger(value)` to obtain a `TInteger` value.</summary>
  public static TInteger ConvertToInteger<TInteger>(Decimal64 value);

  /// <summary>Call `Decimal64.CopySign(value, sign)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 CopySign(Decimal64 value, Decimal64 sign);

  /// <summary>Call `Decimal64.Cos(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Cos(Decimal64 x);

  /// <summary>Call `Decimal64.CosPi(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 CosPi(Decimal64 x);

  /// <summary>Call `Decimal64.Cosh(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Cosh(Decimal64 x);

  /// <summary>Call `Decimal64.CreateChecked(value)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 CreateChecked<TOther>(TOther value);

  /// <summary>Call `Decimal64.CreateSaturating(value)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 CreateSaturating<TOther>(TOther value);

  /// <summary>Call `Decimal64.CreateTruncating(value)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 CreateTruncating<TOther>(TOther value);

  /// <summary>Call `Decimal64.DecodeBinary(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 DecodeBinary(ulong x);

  /// <summary>Call `Decimal64.DecodeDecimal(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 DecodeDecimal(ulong x);

  /// <summary>Call `Decimal64.DegreesToRadians(degrees)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 DegreesToRadians(Decimal64 degrees);

  /// <summary>Call `Decimal64.EncodeBinary(x)` to obtain a `ulong` value.</summary>
  public static ulong EncodeBinary(Decimal64 x);

  /// <summary>Call `Decimal64.EncodeDecimal(x)` to obtain a `ulong` value.</summary>
  public static ulong EncodeDecimal(Decimal64 x);

  /// <summary>Call `Equals(other)` to obtain a `bool` value.</summary>
  public bool Equals(Decimal64 other);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `Decimal64.Exp(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Exp(Decimal64 x);

  /// <summary>Call `Decimal64.Exp10(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Exp10(Decimal64 x);

  /// <summary>Call `Decimal64.Exp10M1(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Exp10M1(Decimal64 x);

  /// <summary>Call `Decimal64.Exp2(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Exp2(Decimal64 x);

  /// <summary>Call `Decimal64.Exp2M1(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Exp2M1(Decimal64 x);

  /// <summary>Call `Decimal64.ExpM1(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 ExpM1(Decimal64 x);

  /// <summary>Call `Decimal64.Floor(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Floor(Decimal64 x);

  /// <summary>Call `Decimal64.FusedMultiplyAdd(left, right, addend)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 FusedMultiplyAdd(Decimal64 left, Decimal64 right, Decimal64 addend);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `Decimal64.GetQuantum(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 GetQuantum(Decimal64 x);

  /// <summary>Call `Decimal64.HaveSameQuantum(x, y)` to obtain a `bool` value.</summary>
  public static bool HaveSameQuantum(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.Hypot(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Hypot(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.ILogB(x)` to obtain a `int` value.</summary>
  public static int ILogB(Decimal64 x);

  /// <summary>Call `Decimal64.Ieee754Remainder(left, right)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Ieee754Remainder(Decimal64 left, Decimal64 right);

  /// <summary>Call `Decimal64.IsEvenInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsEvenInteger(Decimal64 value);

  /// <summary>Call `Decimal64.IsFinite(value)` to obtain a `bool` value.</summary>
  public static bool IsFinite(Decimal64 value);

  /// <summary>Call `Decimal64.IsInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsInfinity(Decimal64 value);

  /// <summary>Call `Decimal64.IsInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsInteger(Decimal64 value);

  /// <summary>Call `Decimal64.IsNaN(value)` to obtain a `bool` value.</summary>
  public static bool IsNaN(Decimal64 value);

  /// <summary>Call `Decimal64.IsNegative(value)` to obtain a `bool` value.</summary>
  public static bool IsNegative(Decimal64 value);

  /// <summary>Call `Decimal64.IsNegativeInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsNegativeInfinity(Decimal64 value);

  /// <summary>Call `Decimal64.IsNormal(value)` to obtain a `bool` value.</summary>
  public static bool IsNormal(Decimal64 value);

  /// <summary>Call `Decimal64.IsOddInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsOddInteger(Decimal64 value);

  /// <summary>Call `Decimal64.IsPositive(value)` to obtain a `bool` value.</summary>
  public static bool IsPositive(Decimal64 value);

  /// <summary>Call `Decimal64.IsPositiveInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsPositiveInfinity(Decimal64 value);

  /// <summary>Call `Decimal64.IsRealNumber(value)` to obtain a `bool` value.</summary>
  public static bool IsRealNumber(Decimal64 value);

  /// <summary>Call `Decimal64.IsSubnormal(value)` to obtain a `bool` value.</summary>
  public static bool IsSubnormal(Decimal64 value);

  /// <summary>Call `Decimal64.Lerp(value1, value2, amount)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Lerp(Decimal64 value1, Decimal64 value2, Decimal64 amount);

  /// <summary>Call `Decimal64.Log(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Log(Decimal64 x);

  /// <summary>Call `Decimal64.Log(x, newBase)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Log(Decimal64 x, Decimal64 newBase);

  /// <summary>Call `Decimal64.Log10(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Log10(Decimal64 x);

  /// <summary>Call `Decimal64.Log10P1(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Log10P1(Decimal64 x);

  /// <summary>Call `Decimal64.Log2(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Log2(Decimal64 x);

  /// <summary>Call `Decimal64.Log2P1(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Log2P1(Decimal64 x);

  /// <summary>Call `Decimal64.LogP1(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 LogP1(Decimal64 x);

  /// <summary>Call `Decimal64.Max(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Max(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.MaxMagnitude(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 MaxMagnitude(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.MaxMagnitudeNumber(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 MaxMagnitudeNumber(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.MaxNative(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 MaxNative(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.MaxNumber(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 MaxNumber(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.Min(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Min(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.MinMagnitude(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 MinMagnitude(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.MinMagnitudeNumber(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 MinMagnitudeNumber(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.MinNative(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 MinNative(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.MinNumber(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 MinNumber(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.MultiplyAddEstimate(left, right, addend)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 MultiplyAddEstimate(Decimal64 left, Decimal64 right, Decimal64 addend);

  /// <summary>Call `Decimal64.Parse(utf8Text, style, provider)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Call `Decimal64.Parse(utf8Text, provider)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Call `Decimal64.Parse(s, style, provider)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Parse(ReadOnlySpan<char> s, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Call `Decimal64.Parse(s, provider)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Call `Decimal64.Parse(s)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Parse(string s);

  /// <summary>Call `Decimal64.Parse(s, style)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Parse(string s, NumberStyles style);

  /// <summary>Call `Decimal64.Parse(s, style, provider)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Call `Decimal64.Parse(s, provider)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Parse(string s, IFormatProvider provider);

  /// <summary>Call `Decimal64.Pow(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Pow(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.Quantize(x, y)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Quantize(Decimal64 x, Decimal64 y);

  /// <summary>Call `Decimal64.RadiansToDegrees(radians)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 RadiansToDegrees(Decimal64 radians);

  /// <summary>Call `Decimal64.ReciprocalEstimate(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 ReciprocalEstimate(Decimal64 x);

  /// <summary>Call `Decimal64.ReciprocalSqrtEstimate(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 ReciprocalSqrtEstimate(Decimal64 x);

  /// <summary>Call `Decimal64.RootN(x, n)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 RootN(Decimal64 x, int n);

  /// <summary>Call `Decimal64.Round(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Round(Decimal64 x);

  /// <summary>Call `Decimal64.Round(x, digits)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Round(Decimal64 x, int digits);

  /// <summary>Call `Decimal64.Round(x, digits, mode)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Round(Decimal64 x, int digits, MidpointRounding mode);

  /// <summary>Call `Decimal64.Round(x, mode)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Round(Decimal64 x, MidpointRounding mode);

  /// <summary>Call `Decimal64.ScaleB(x, n)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 ScaleB(Decimal64 x, int n);

  /// <summary>Call `Decimal64.Sign(value)` to obtain a `int` value.</summary>
  public static int Sign(Decimal64 value);

  /// <summary>Call `Decimal64.Sin(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Sin(Decimal64 x);

  /// <summary>Call `Decimal64.SinCos(x)` to obtain a `ValueTuple&lt;Decimal64,Decimal64&gt;` value.</summary>
  public static ValueTuple<Decimal64,Decimal64> SinCos(Decimal64 x);

  /// <summary>Call `Decimal64.SinCosPi(x)` to obtain a `ValueTuple&lt;Decimal64,Decimal64&gt;` value.</summary>
  public static ValueTuple<Decimal64,Decimal64> SinCosPi(Decimal64 x);

  /// <summary>Call `Decimal64.SinPi(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 SinPi(Decimal64 x);

  /// <summary>Call `Decimal64.Sinh(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Sinh(Decimal64 x);

  /// <summary>Call `Decimal64.Sqrt(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Sqrt(Decimal64 x);

  /// <summary>Call `Decimal64.Tan(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Tan(Decimal64 x);

  /// <summary>Call `Decimal64.TanPi(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 TanPi(Decimal64 x);

  /// <summary>Call `Decimal64.Tanh(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Tanh(Decimal64 x);

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();

  /// <summary>Call `ToString(provider)` to obtain a `string` value.</summary>
  public string ToString(IFormatProvider provider);

  /// <summary>Call `ToString(format)` to obtain a `string` value.</summary>
  public string ToString(string format);

  /// <summary>Call `ToString(format, provider)` to obtain a `string` value.</summary>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Call `Decimal64.Truncate(x)` to obtain a `Decimal64` value.</summary>
  public static Decimal64 Truncate(Decimal64 x);

  /// <summary>Call `TryFormat(utf8Destination, bytesWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `TryFormat(destination, charsWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `Decimal64.TryParse(utf8Text, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out Decimal64 result);

  /// <summary>Call `Decimal64.TryParse(utf8Text, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out Decimal64 result);

  /// <summary>Call `Decimal64.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Decimal64 result);

  /// <summary>Call `Decimal64.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out Decimal64 result);

  /// <summary>Call `Decimal64.TryParse(s, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, out Decimal64 result);

  /// <summary>Call `Decimal64.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out Decimal64 result);

  /// <summary>Call `Decimal64.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, IFormatProvider provider, out Decimal64 result);

  /// <summary>Call `Decimal64.TryParse(s, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, out Decimal64 result);

  /// <summary>Call `Decimal64.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out Decimal64 result, out int bytesConsumed);

  /// <summary>Call `Decimal64.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Decimal64 result, out int charsConsumed);

  /// <summary>Call `Decimal64.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out Decimal64 result, out int charsConsumed);
}
