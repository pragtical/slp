using System.Runtime.Intrinsics.Arm;

/// <summary>Use `SveSm4` from `System.Runtime.Intrinsics.Arm.SveSm4`.</summary>
public class SveSm4 : ArmBase {

  /// <summary>Access the `bool` property `SveSm4.IsSupported`.</summary>
  public static bool IsSupported { get; }

  /// <summary>Call `SveSm4.Encode(value, roundKeys)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> Encode(Vector<uint> value, Vector<uint> roundKeys);

  /// <summary>Call `SveSm4.KeyUpdate(value, constant)` to obtain a `Vector&lt;uint&gt;` value.</summary>
  public static Vector<uint> KeyUpdate(Vector<uint> value, Vector<uint> constant);

  /// <summary>Use `Arm64` from `System.Runtime.Intrinsics.Arm.SveSm4.Arm64`.</summary>
  public class Arm64 : Arm64 {

    /// <summary>Access the `bool` property `Arm64.IsSupported`.</summary>
    public static bool IsSupported { get; }
  }
}
