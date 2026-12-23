using System.Runtime.Intrinsics.X86;

/// <summary>Provides access to Intel SERIALIZE hardware instruction via intrinsics.</summary>
public class X86Serialize : X86Base {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>void _serialize (void);</summary>
  public static void Serialize();

  /// <summary>Provides access to the x86 SERIALIZE hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 : X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }
  }
}
