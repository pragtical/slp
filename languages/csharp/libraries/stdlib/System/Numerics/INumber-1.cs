using System.Numerics;

/// <summary>Defines a number type.</summary>
public interface INumber<TSelf> {

  /// <summary>Clamps a value to an inclusive minimum and maximum value.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <exception cref="T:System.ArgumentException">`min` is greater than `max`.</exception>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static TSelf Clamp(TSelf value, TSelf min, TSelf max);

  /// <summary>Clamps a value to an inclusive minimum and maximum value using platform-specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <exception cref="T:System.ArgumentException">`min` is greater than `max`.</exception>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static TSelf ClampNative(TSelf value, TSelf min, TSelf max);

  /// <summary>Copies the sign of a value to the sign of another value.</summary>
  /// <param name="value">The value whose magnitude is used in the result.</param>
  /// <param name="sign">The value whose sign is used in the result.</param>
  /// <returns>A value with the magnitude of `value` and the sign of `sign`.</returns>
  public static TSelf CopySign(TSelf value, TSelf sign);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static TSelf Max(TSelf x, TSelf y);

  /// <summary>Compares two values to compute which is greater using platform-specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static TSelf MaxNative(TSelf x, TSelf y);

  /// <summary>Compares two values to compute which is greater and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static TSelf MaxNumber(TSelf x, TSelf y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static TSelf Min(TSelf x, TSelf y);

  /// <summary>Compares two values to compute which is lesser using platform-specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is lesser than `y`; otherwise, `y`.</returns>
  public static TSelf MinNative(TSelf x, TSelf y);

  /// <summary>Compares two values to compute which is lesser and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static TSelf MinNumber(TSelf x, TSelf y);

  /// <summary>Computes the sign of a value.</summary>
  /// <param name="value">The value whose sign is to be computed.</param>
  /// <returns>A positive value if `value` is positive, `0` if `value` is zero, and a negative value if `value` is negative.</returns>
  public static int Sign(TSelf value);
}
