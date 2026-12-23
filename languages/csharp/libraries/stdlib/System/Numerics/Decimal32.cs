using System.Numerics;

/// <summary>Use `Decimal32` from `System.Numerics.Decimal32`.</summary>
public struct Decimal32 {

  /// <summary>Access the `Decimal32` property `Decimal32.E`.</summary>
  public static Decimal32 E { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.Epsilon`.</summary>
  public static Decimal32 Epsilon { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.MaxValue`.</summary>
  public static Decimal32 MaxValue { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.MinValue`.</summary>
  public static Decimal32 MinValue { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.NaN`.</summary>
  public static Decimal32 NaN { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.NegativeInfinity`.</summary>
  public static Decimal32 NegativeInfinity { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.NegativeOne`.</summary>
  public static Decimal32 NegativeOne { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.NegativeZero`.</summary>
  public static Decimal32 NegativeZero { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.One`.</summary>
  public static Decimal32 One { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.Pi`.</summary>
  public static Decimal32 Pi { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.PositiveInfinity`.</summary>
  public static Decimal32 PositiveInfinity { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.Tau`.</summary>
  public static Decimal32 Tau { get; }

  /// <summary>Access the `Decimal32` property `Decimal32.Zero`.</summary>
  public static Decimal32 Zero { get; }

  /// <summary>Call `Decimal32.Abs(value)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Abs(Decimal32 value);

  /// <summary>Call `Decimal32.Acos(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Acos(Decimal32 x);

  /// <summary>Call `Decimal32.AcosPi(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 AcosPi(Decimal32 x);

  /// <summary>Call `Decimal32.Acosh(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Acosh(Decimal32 x);

  /// <summary>Call `Decimal32.Asin(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Asin(Decimal32 x);

  /// <summary>Call `Decimal32.AsinPi(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 AsinPi(Decimal32 x);

  /// <summary>Call `Decimal32.Asinh(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Asinh(Decimal32 x);

  /// <summary>Call `Decimal32.Atan(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Atan(Decimal32 x);

  /// <summary>Call `Decimal32.Atan2(y, x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Atan2(Decimal32 y, Decimal32 x);

  /// <summary>Call `Decimal32.Atan2Pi(y, x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Atan2Pi(Decimal32 y, Decimal32 x);

  /// <summary>Call `Decimal32.AtanPi(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 AtanPi(Decimal32 x);

  /// <summary>Call `Decimal32.Atanh(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Atanh(Decimal32 x);

  /// <summary>Call `Decimal32.BitDecrement(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 BitDecrement(Decimal32 x);

  /// <summary>Call `Decimal32.BitIncrement(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 BitIncrement(Decimal32 x);

  /// <summary>Call `Decimal32.Cbrt(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Cbrt(Decimal32 x);

  /// <summary>Call `Decimal32.Ceiling(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Ceiling(Decimal32 x);

  /// <summary>Call `Decimal32.Clamp(value, min, max)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Clamp(Decimal32 value, Decimal32 min, Decimal32 max);

  /// <summary>Call `Decimal32.ClampNative(value, min, max)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 ClampNative(Decimal32 value, Decimal32 min, Decimal32 max);

  /// <summary>Call `CompareTo(other)` to obtain a `int` value.</summary>
  public int CompareTo(Decimal32 other);

  /// <summary>Call `CompareTo(value)` to obtain a `int` value.</summary>
  public int CompareTo(object value);

  /// <summary>Call `Decimal32.ConvertToIntegerNative(value)` to obtain a `TInteger` value.</summary>
  public static TInteger ConvertToIntegerNative<TInteger>(Decimal32 value);

  /// <summary>Call `Decimal32.ConvertToInteger(value)` to obtain a `TInteger` value.</summary>
  public static TInteger ConvertToInteger<TInteger>(Decimal32 value);

  /// <summary>Call `Decimal32.CopySign(value, sign)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 CopySign(Decimal32 value, Decimal32 sign);

  /// <summary>Call `Decimal32.Cos(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Cos(Decimal32 x);

  /// <summary>Call `Decimal32.CosPi(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 CosPi(Decimal32 x);

  /// <summary>Call `Decimal32.Cosh(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Cosh(Decimal32 x);

  /// <summary>Call `Decimal32.CreateChecked(value)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 CreateChecked<TOther>(TOther value);

  /// <summary>Call `Decimal32.CreateSaturating(value)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 CreateSaturating<TOther>(TOther value);

  /// <summary>Call `Decimal32.CreateTruncating(value)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 CreateTruncating<TOther>(TOther value);

  /// <summary>Call `Decimal32.DecodeBinary(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 DecodeBinary(uint x);

  /// <summary>Call `Decimal32.DecodeDecimal(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 DecodeDecimal(uint x);

  /// <summary>Call `Decimal32.DegreesToRadians(degrees)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 DegreesToRadians(Decimal32 degrees);

  /// <summary>Call `Decimal32.EncodeBinary(x)` to obtain a `uint` value.</summary>
  public static uint EncodeBinary(Decimal32 x);

  /// <summary>Call `Decimal32.EncodeDecimal(x)` to obtain a `uint` value.</summary>
  public static uint EncodeDecimal(Decimal32 x);

  /// <summary>Call `Equals(other)` to obtain a `bool` value.</summary>
  public bool Equals(Decimal32 other);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `Decimal32.Exp(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Exp(Decimal32 x);

  /// <summary>Call `Decimal32.Exp10(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Exp10(Decimal32 x);

  /// <summary>Call `Decimal32.Exp10M1(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Exp10M1(Decimal32 x);

  /// <summary>Call `Decimal32.Exp2(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Exp2(Decimal32 x);

  /// <summary>Call `Decimal32.Exp2M1(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Exp2M1(Decimal32 x);

  /// <summary>Call `Decimal32.ExpM1(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 ExpM1(Decimal32 x);

  /// <summary>Call `Decimal32.Floor(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Floor(Decimal32 x);

  /// <summary>Call `Decimal32.FusedMultiplyAdd(left, right, addend)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 FusedMultiplyAdd(Decimal32 left, Decimal32 right, Decimal32 addend);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `Decimal32.GetQuantum(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 GetQuantum(Decimal32 x);

  /// <summary>Call `Decimal32.HaveSameQuantum(x, y)` to obtain a `bool` value.</summary>
  public static bool HaveSameQuantum(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.Hypot(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Hypot(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.ILogB(x)` to obtain a `int` value.</summary>
  public static int ILogB(Decimal32 x);

  /// <summary>Call `Decimal32.Ieee754Remainder(left, right)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Ieee754Remainder(Decimal32 left, Decimal32 right);

  /// <summary>Call `Decimal32.IsEvenInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsEvenInteger(Decimal32 value);

  /// <summary>Call `Decimal32.IsFinite(value)` to obtain a `bool` value.</summary>
  public static bool IsFinite(Decimal32 value);

  /// <summary>Call `Decimal32.IsInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsInfinity(Decimal32 value);

  /// <summary>Call `Decimal32.IsInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsInteger(Decimal32 value);

  /// <summary>Call `Decimal32.IsNaN(value)` to obtain a `bool` value.</summary>
  public static bool IsNaN(Decimal32 value);

  /// <summary>Call `Decimal32.IsNegative(value)` to obtain a `bool` value.</summary>
  public static bool IsNegative(Decimal32 value);

  /// <summary>Call `Decimal32.IsNegativeInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsNegativeInfinity(Decimal32 value);

  /// <summary>Call `Decimal32.IsNormal(value)` to obtain a `bool` value.</summary>
  public static bool IsNormal(Decimal32 value);

  /// <summary>Call `Decimal32.IsOddInteger(value)` to obtain a `bool` value.</summary>
  public static bool IsOddInteger(Decimal32 value);

  /// <summary>Call `Decimal32.IsPositive(value)` to obtain a `bool` value.</summary>
  public static bool IsPositive(Decimal32 value);

  /// <summary>Call `Decimal32.IsPositiveInfinity(value)` to obtain a `bool` value.</summary>
  public static bool IsPositiveInfinity(Decimal32 value);

  /// <summary>Call `Decimal32.IsRealNumber(value)` to obtain a `bool` value.</summary>
  public static bool IsRealNumber(Decimal32 value);

  /// <summary>Call `Decimal32.IsSubnormal(value)` to obtain a `bool` value.</summary>
  public static bool IsSubnormal(Decimal32 value);

  /// <summary>Call `Decimal32.Lerp(value1, value2, amount)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Lerp(Decimal32 value1, Decimal32 value2, Decimal32 amount);

  /// <summary>Call `Decimal32.Log(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Log(Decimal32 x);

  /// <summary>Call `Decimal32.Log(x, newBase)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Log(Decimal32 x, Decimal32 newBase);

  /// <summary>Call `Decimal32.Log10(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Log10(Decimal32 x);

  /// <summary>Call `Decimal32.Log10P1(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Log10P1(Decimal32 x);

  /// <summary>Call `Decimal32.Log2(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Log2(Decimal32 x);

  /// <summary>Call `Decimal32.Log2P1(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Log2P1(Decimal32 x);

  /// <summary>Call `Decimal32.LogP1(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 LogP1(Decimal32 x);

  /// <summary>Call `Decimal32.Max(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Max(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.MaxMagnitude(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 MaxMagnitude(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.MaxMagnitudeNumber(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 MaxMagnitudeNumber(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.MaxNative(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 MaxNative(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.MaxNumber(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 MaxNumber(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.Min(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Min(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.MinMagnitude(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 MinMagnitude(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.MinMagnitudeNumber(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 MinMagnitudeNumber(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.MinNative(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 MinNative(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.MinNumber(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 MinNumber(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.MultiplyAddEstimate(left, right, addend)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 MultiplyAddEstimate(Decimal32 left, Decimal32 right, Decimal32 addend);

  /// <summary>Call `Decimal32.Parse(utf8Text, style, provider)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Call `Decimal32.Parse(utf8Text, provider)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Call `Decimal32.Parse(s, style, provider)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Parse(ReadOnlySpan<char> s, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Call `Decimal32.Parse(s, provider)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Call `Decimal32.Parse(s)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Parse(string s);

  /// <summary>Call `Decimal32.Parse(s, style)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Parse(string s, NumberStyles style);

  /// <summary>Call `Decimal32.Parse(s, style, provider)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Call `Decimal32.Parse(s, provider)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Parse(string s, IFormatProvider provider);

  /// <summary>Call `Decimal32.Pow(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Pow(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.Quantize(x, y)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Quantize(Decimal32 x, Decimal32 y);

  /// <summary>Call `Decimal32.RadiansToDegrees(radians)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 RadiansToDegrees(Decimal32 radians);

  /// <summary>Call `Decimal32.ReciprocalEstimate(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 ReciprocalEstimate(Decimal32 x);

  /// <summary>Call `Decimal32.ReciprocalSqrtEstimate(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 ReciprocalSqrtEstimate(Decimal32 x);

  /// <summary>Call `Decimal32.RootN(x, n)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 RootN(Decimal32 x, int n);

  /// <summary>Call `Decimal32.Round(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Round(Decimal32 x);

  /// <summary>Call `Decimal32.Round(x, digits)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Round(Decimal32 x, int digits);

  /// <summary>Call `Decimal32.Round(x, digits, mode)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Round(Decimal32 x, int digits, MidpointRounding mode);

  /// <summary>Call `Decimal32.Round(x, mode)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Round(Decimal32 x, MidpointRounding mode);

  /// <summary>Call `Decimal32.ScaleB(x, n)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 ScaleB(Decimal32 x, int n);

  /// <summary>Call `Decimal32.Sign(value)` to obtain a `int` value.</summary>
  public static int Sign(Decimal32 value);

  /// <summary>Call `Decimal32.Sin(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Sin(Decimal32 x);

  /// <summary>Call `Decimal32.SinCos(x)` to obtain a `ValueTuple&lt;Decimal32,Decimal32&gt;` value.</summary>
  public static ValueTuple<Decimal32,Decimal32> SinCos(Decimal32 x);

  /// <summary>Call `Decimal32.SinCosPi(x)` to obtain a `ValueTuple&lt;Decimal32,Decimal32&gt;` value.</summary>
  public static ValueTuple<Decimal32,Decimal32> SinCosPi(Decimal32 x);

  /// <summary>Call `Decimal32.SinPi(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 SinPi(Decimal32 x);

  /// <summary>Call `Decimal32.Sinh(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Sinh(Decimal32 x);

  /// <summary>Call `Decimal32.Sqrt(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Sqrt(Decimal32 x);

  /// <summary>Call `Decimal32.Tan(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Tan(Decimal32 x);

  /// <summary>Call `Decimal32.TanPi(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 TanPi(Decimal32 x);

  /// <summary>Call `Decimal32.Tanh(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Tanh(Decimal32 x);

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();

  /// <summary>Call `ToString(provider)` to obtain a `string` value.</summary>
  public string ToString(IFormatProvider provider);

  /// <summary>Call `ToString(format)` to obtain a `string` value.</summary>
  public string ToString(string format);

  /// <summary>Call `ToString(format, provider)` to obtain a `string` value.</summary>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Call `Decimal32.Truncate(x)` to obtain a `Decimal32` value.</summary>
  public static Decimal32 Truncate(Decimal32 x);

  /// <summary>Call `TryFormat(utf8Destination, bytesWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `TryFormat(destination, charsWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `Decimal32.TryParse(utf8Text, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out Decimal32 result);

  /// <summary>Call `Decimal32.TryParse(utf8Text, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out Decimal32 result);

  /// <summary>Call `Decimal32.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Decimal32 result);

  /// <summary>Call `Decimal32.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out Decimal32 result);

  /// <summary>Call `Decimal32.TryParse(s, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<char> s, out Decimal32 result);

  /// <summary>Call `Decimal32.TryParse(s, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out Decimal32 result);

  /// <summary>Call `Decimal32.TryParse(s, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, IFormatProvider provider, out Decimal32 result);

  /// <summary>Call `Decimal32.TryParse(s, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(string s, out Decimal32 result);

  /// <summary>Call `Decimal32.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out Decimal32 result, out int bytesConsumed);

  /// <summary>Call `Decimal32.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out Decimal32 result, out int charsConsumed);

  /// <summary>Call `Decimal32.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out Decimal32 result, out int charsConsumed);
}
