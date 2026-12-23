using System.Runtime.Intrinsics.Arm;

/// <summary>Use `Sm4` from `System.Runtime.Intrinsics.Arm.Sm4`.</summary>
public class Sm4 : ArmBase {

  /// <summary>Access the `bool` property `Sm4.IsSupported`.</summary>
  public static bool IsSupported { get; }

  /// <summary>Call `Sm4.Encode(value, roundKeys)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> Encode(Vector128<uint> value, Vector128<uint> roundKeys);

  /// <summary>Call `Sm4.KeyUpdate(value, constant)` to obtain a `Vector128&lt;uint&gt;` value.</summary>
  public static Vector128<uint> KeyUpdate(Vector128<uint> value, Vector128<uint> constant);

  /// <summary>Use `Arm64` from `System.Runtime.Intrinsics.Arm.Sm4.Arm64`.</summary>
  public class Arm64 : Arm64 {

    /// <summary>Access the `bool` property `Arm64.IsSupported`.</summary>
    public static bool IsSupported { get; }
  }
}
