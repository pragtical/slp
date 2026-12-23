using System.Runtime.Intrinsics.X86;

/// <summary>This class provides access to Intel LZCNT hardware instructions via intrinsics.</summary>
public class Lzcnt : X86Base {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>unsigned int _lzcnt_u32 (unsigned int a) LZCNT reg, reg/m32</summary>
  public static uint LeadingZeroCount(uint value);

  /// <summary>Provides access to the x86 LZCNT hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>unsigned __int64 _lzcnt_u64 (unsigned __int64 a) LZCNT reg, reg/m64</summary>
    public static ulong LeadingZeroCount(ulong value);
  }
}
