using System;

/// <summary>Specifies the strategy that mathematical rounding methods should use to round a number.</summary>
public enum MidpointRounding {

  /// <summary>The strategy of rounding to the nearest number, and when a number is halfway between two others, it's rounded toward the nearest even number.</summary>
  ToEven,

  /// <summary>The strategy of rounding to the nearest number, and when a number is halfway between two others, it's rounded toward the nearest number that's away from zero.</summary>
  AwayFromZero,

  /// <summary>The strategy of directed rounding toward zero, with the result closest to and no greater in magnitude than the infinitely precise result.</summary>
  ToZero,

  /// <summary>The strategy of downwards-directed rounding, with the result closest to and no greater than the infinitely precise result.</summary>
  ToNegativeInfinity,

  /// <summary>The strategy of upwards-directed rounding, with the result closest to and no less than the infinitely precise result.</summary>
  ToPositiveInfinity,
}
