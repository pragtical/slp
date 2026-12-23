using System.Runtime.Intrinsics.X86;

/// <summary>Use `FloatRoundingMode` from `System.Runtime.Intrinsics.X86.FloatRoundingMode`.</summary>
public enum FloatRoundingMode {

  /// <summary>_MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC</summary>
  ToEven,

  /// <summary>_MM_FROUND_TO_NEG_INF | _MM_FROUND_NO_EXC</summary>
  ToNegativeInfinity,

  /// <summary>_MM_FROUND_TO_POS_INF | _MM_FROUND_NO_EXC</summary>
  ToPositiveInfinity,

  /// <summary>_MM_FROUND_TO_ZERO | _MM_FROUND_NO_EXC</summary>
  ToZero,
}
