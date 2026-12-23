using System.Runtime.Intrinsics.Arm;

/// <summary>Use `SveSha3` from `System.Runtime.Intrinsics.Arm.SveSha3`.</summary>
public class SveSha3 : ArmBase {

  /// <summary>Access the `bool` property `SveSha3.IsSupported`.</summary>
  public static bool IsSupported { get; }

  /// <summary>Call `SveSha3.BitwiseRotateLeftBy1AndXor(xor, rol1)` to obtain a `Vector&lt;long&gt;` value.</summary>
  public static Vector<long> BitwiseRotateLeftBy1AndXor(Vector<long> xor, Vector<long> rol1);

  /// <summary>Call `SveSha3.BitwiseRotateLeftBy1AndXor(xor, rol1)` to obtain a `Vector&lt;ulong&gt;` value.</summary>
  public static Vector<ulong> BitwiseRotateLeftBy1AndXor(Vector<ulong> xor, Vector<ulong> rol1);

  /// <summary>Use `Arm64` from `System.Runtime.Intrinsics.Arm.SveSha3.Arm64`.</summary>
  public class Arm64 : Arm64 {

    /// <summary>Access the `bool` property `Arm64.IsSupported`.</summary>
    public static bool IsSupported { get; }
  }
}
