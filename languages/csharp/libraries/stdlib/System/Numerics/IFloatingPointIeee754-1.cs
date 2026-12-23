using System.Numerics;

/// <summary>Defines an IEEE 754 floating-point type.</summary>
public interface IFloatingPointIeee754<TSelf> {

  /// <summary>Gets the smallest value such that can be added to `0` that does not result in `0`.</summary>
  public static TSelf Epsilon { get; }

  /// <summary>Gets a value that represents `NaN`.</summary>
  public static TSelf NaN { get; }

  /// <summary>Gets a value that represents negative `infinity`.</summary>
  public static TSelf NegativeInfinity { get; }

  /// <summary>Gets a value that represents negative `zero`.</summary>
  public static TSelf NegativeZero { get; }

  /// <summary>Gets a value that represents positive `infinity`.</summary>
  public static TSelf PositiveInfinity { get; }

  /// <summary>Computes the arc-tangent for the quotient of two values.</summary>
  /// <param name="y">The y-coordinate of a point.</param>
  /// <param name="x">The x-coordinate of a point.</param>
  /// <returns>The arc-tangent of `y` divided-by `x`.</returns>
  public static TSelf Atan2(TSelf y, TSelf x);

  /// <summary>Computes the arc-tangent for the quotient of two values and divides the result by `pi`.</summary>
  /// <param name="y">The y-coordinate of a point.</param>
  /// <param name="x">The x-coordinate of a point.</param>
  /// <returns>The arc-tangent of `y` divided-by `x`, divided by `pi`.</returns>
  public static TSelf Atan2Pi(TSelf y, TSelf x);

  /// <summary>Returns the largest value that compares less than a specified value.</summary>
  /// <param name="x">The value to be bitwise decremented.</param>
  /// <returns>The largest value that compares less than `x`.</returns>
  public static TSelf BitDecrement(TSelf x);

  /// <summary>Returns the smallest value that compares greater than a specified value.</summary>
  /// <param name="x">The value to be bitwise incremented.</param>
  /// <returns>The smallest value that compares greater than `x`.</returns>
  public static TSelf BitIncrement(TSelf x);

  /// <summary>Computes the fused multiply-add of three values.</summary>
  /// <param name="left">The value that `right` multiplies.</param>
  /// <param name="right">The value that multiplies `left`.</param>
  /// <param name="addend">The value that is added to the product of `left` and `right`.</param>
  /// <returns>The result of `left` times `right` plus `addend` computed as one ternary operation.</returns>
  public static TSelf FusedMultiplyAdd(TSelf left, TSelf right, TSelf addend);

  /// <summary>Computes the remainder of two values as specified by IEEE 754.</summary>
  /// <param name="left">The value that `right` divides.</param>
  /// <param name="right">The value that divides `left`.</param>
  /// <returns>The remainder of `left` divided by `right` as specified by IEEE 754.</returns>
  public static TSelf Ieee754Remainder(TSelf left, TSelf right);

  /// <summary>Computes the integer logarithm of a value.</summary>
  /// <param name="x">The value whose integer logarithm is to be computed.</param>
  /// <returns>The integer logarithm of `x`.</returns>
  public static int ILogB(TSelf x);

  /// <summary>Performs a linear interpolation between two values based on the given weight.</summary>
  /// <param name="value1">The first value, which is intended to be the lower bound.</param>
  /// <param name="value2">The second value, which is intended to be the upper bound.</param>
  /// <param name="amount">A value, intended to be between 0 and 1, that indicates the weight of the interpolation.</param>
  /// <returns>The interpolated value.</returns>
  public static TSelf Lerp(TSelf value1, TSelf value2, TSelf amount);

  /// <summary>Computes an estimate of the reciprocal of a value.</summary>
  /// <param name="x">The value whose estimate of the reciprocal is to be computed.</param>
  /// <returns>An estimate of the reciprocal of `x`.</returns>
  public static TSelf ReciprocalEstimate(TSelf x);

  /// <summary>Computes an estimate of the reciprocal square root of a value.</summary>
  /// <param name="x">The value whose estimate of the reciprocal square root is to be computed.</param>
  /// <returns>An estimate of the reciprocal square root of `x`.</returns>
  public static TSelf ReciprocalSqrtEstimate(TSelf x);

  /// <summary>Computes the product of a value and its base-radix raised to the specified power.</summary>
  /// <param name="x">The value that base-radix raised to the power of `n` multiplies.</param>
  /// <param name="n">The value to which base-radix is raised before multipliying `x`.</param>
  /// <returns>The product of `x` and base-radix raised to the power of `n`.</returns>
  public static TSelf ScaleB(TSelf x, int n);
}
