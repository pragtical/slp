using System.Runtime.Intrinsics.Arm;

/// <summary>This class provides access to the ARM base hardware instructions via intrinsics.</summary>
public class ArmBase {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>A32: CLZ Rd, Rm A64: CLZ Wd, Wn</summary>
  public static int LeadingZeroCount(int value);

  /// <summary>Call `ArmBase.LeadingZeroCount(value)` to obtain a `int` value.</summary>
  public static int LeadingZeroCount(IntPtr value);

  /// <summary>Call `ArmBase.LeadingZeroCount(value)` to obtain a `int` value.</summary>
  public static int LeadingZeroCount(UIntPtr value);

  /// <summary>A32: CLZ Rd, Rm A64: CLZ Wd, Wn</summary>
  public static int LeadingZeroCount(uint value);

  /// <summary>A32: RBIT Rd, Rm A64: RBIT Wd, Wn</summary>
  public static int ReverseElementBits(int value);

  /// <summary>Call `ArmBase.ReverseElementBits(value)` to obtain a `IntPtr` value.</summary>
  public static IntPtr ReverseElementBits(IntPtr value);

  /// <summary>Call `ArmBase.ReverseElementBits(value)` to obtain a `UIntPtr` value.</summary>
  public static UIntPtr ReverseElementBits(UIntPtr value);

  /// <summary>A32: RBIT Rd, Rm A64: RBIT Wd, Wn</summary>
  public static uint ReverseElementBits(uint value);

  /// <summary>A32: YIELD A64: YIELD</summary>
  public static void Yield();

  /// <summary>Provides access to the ARM base hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class Arm64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>A64: CLS Wd, Wn.</summary>
    public static int LeadingSignCount(int value);

    /// <summary>A64: CLS Xd, Xn.</summary>
    public static int LeadingSignCount(long value);

    /// <summary>Call `Arm64.LeadingSignCount(value)` to obtain a `int` value.</summary>
    public static int LeadingSignCount(IntPtr value);

    /// <summary>A64: CLZ Xd, Xn.</summary>
    public static int LeadingZeroCount(long value);

    /// <summary>A64: CLZ Xd, Xn.</summary>
    public static int LeadingZeroCount(ulong value);

    /// <summary>A64: SMULH Xd, Xn, Xm</summary>
    public static long MultiplyHigh(long left, long right);

    /// <summary>A64: UMULH Xd, Xn, Xm</summary>
    public static ulong MultiplyHigh(ulong left, ulong right);

    /// <summary>A64: RBIT Xd, Xn.</summary>
    public static long ReverseElementBits(long value);

    /// <summary>A64: RBIT Xd, Xn.</summary>
    public static ulong ReverseElementBits(ulong value);
  }
}
