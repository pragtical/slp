using System.Runtime.Intrinsics.X86;

/// <summary>This class provides access to Intel POPCNT hardware instructions via intrinsics.</summary>
public class Popcnt : Sse42 {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>int _mm_popcnt_u32 (unsigned int a) POPCNT reg, reg/m32</summary>
  public static uint PopCount(uint value);

  /// <summary>Provides access to the x86 POPCNT hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>__int64 _mm_popcnt_u64 (unsigned __int64 a) POPCNT reg64, reg/m64</summary>
    public static ulong PopCount(ulong value);
  }
}
