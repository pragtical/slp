using System.Runtime.Intrinsics.Arm;

/// <summary>Use `SveMaskPattern` from `System.Runtime.Intrinsics.Arm.SveMaskPattern`.</summary>
public enum SveMaskPattern {

  /// <summary>POW2</summary>
  LargestPowerOf2,

  /// <summary>VL1</summary>
  VectorCount1,

  /// <summary>VL2</summary>
  VectorCount2,

  /// <summary>VL3</summary>
  VectorCount3,

  /// <summary>VL4</summary>
  VectorCount4,

  /// <summary>VL5</summary>
  VectorCount5,

  /// <summary>VL6</summary>
  VectorCount6,

  /// <summary>VL7</summary>
  VectorCount7,

  /// <summary>VL8</summary>
  VectorCount8,

  /// <summary>VL16</summary>
  VectorCount16,

  /// <summary>VL32</summary>
  VectorCount32,

  /// <summary>VL64</summary>
  VectorCount64,

  /// <summary>VL128</summary>
  VectorCount128,

  /// <summary>VL256</summary>
  VectorCount256,

  /// <summary>MUL4</summary>
  LargestMultipleOf4,

  /// <summary>MUL3</summary>
  LargestMultipleOf3,

  /// <summary>ALL</summary>
  All,
}
