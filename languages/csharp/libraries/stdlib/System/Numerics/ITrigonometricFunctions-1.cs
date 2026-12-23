using System.Numerics;

/// <summary>Defines support for trigonometric functions.</summary>
public interface ITrigonometricFunctions<TSelf> {

  /// <summary>Computes the arc-cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose arc-cosine is to be computed.</param>
  /// <returns>The arc-cosine of `x`.</returns>
  public static TSelf Acos(TSelf x);

  /// <summary>Computes the arc-cosine of a value and divides the result by `pi`.</summary>
  /// <param name="x">The value whose arc-cosine is to be computed.</param>
  /// <returns>The arc-cosine of `x`, divided by `pi`.</returns>
  public static TSelf AcosPi(TSelf x);

  /// <summary>Computes the arc-sine of a value.</summary>
  /// <param name="x">The value, in radians, whose arc-sine is to be computed.</param>
  /// <returns>The arc-sine of `x`.</returns>
  public static TSelf Asin(TSelf x);

  /// <summary>Computes the arc-sine of a value and divides the result by `pi`.</summary>
  /// <param name="x">The value whose arc-sine is to be computed.</param>
  /// <returns>The arc-sine of `x`, divided by `pi`.</returns>
  public static TSelf AsinPi(TSelf x);

  /// <summary>Computes the arc-tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose arc-tangent is to be computed.</param>
  /// <returns>The arc-tangent of `x`.</returns>
  public static TSelf Atan(TSelf x);

  /// <summary>Computes the arc-tangent of a value and divides the result by pi.</summary>
  /// <param name="x">The value whose arc-tangent is to be computed.</param>
  /// <returns>The arc-tangent of `x`, divided by `pi`.</returns>
  public static TSelf AtanPi(TSelf x);

  /// <summary>Computes the cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose cosine is to be computed.</param>
  /// <returns>The cosine of `x`.</returns>
  public static TSelf Cos(TSelf x);

  /// <summary>Computes the cosine of a value that has been multipled by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, whose cosine is to be computed.</param>
  /// <returns>The cosine of `x` multiplied-by `pi`.</returns>
  public static TSelf CosPi(TSelf x);

  /// <summary>Converts a given value from degrees to radians.</summary>
  /// <param name="degrees">The value to convert to radians.</param>
  /// <returns>The value of `degrees` converted to radians.</returns>
  public static TSelf DegreesToRadians(TSelf degrees);

  /// <summary>Converts a given value from radians to degrees.</summary>
  /// <param name="radians">The value to convert to degrees.</param>
  /// <returns>The value of `radians` converted to degrees.</returns>
  public static TSelf RadiansToDegrees(TSelf radians);

  /// <summary>Computes the sine of a value.</summary>
  /// <param name="x">The value, in radians, whose sine is to be computed.</param>
  /// <returns>The sine of `x`.</returns>
  public static TSelf Sin(TSelf x);

  /// <summary>Computes the sine and cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose sine and cosine are to be computed.</param>
  /// <returns>The sine and cosine of `x`.</returns>
  public static ValueTuple<TSelf,TSelf> SinCos(TSelf x);

  /// <summary>Computes the sine and cosine of a value that has been multiplied by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, that is multipled by `pi` before computing its sine and cosine.</param>
  /// <returns>The sine and cosine of`x` multiplied-by `pi`.</returns>
  public static ValueTuple<TSelf,TSelf> SinCosPi(TSelf x);

  /// <summary>Computes the sine of a value that has been multiplied by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, that is multipled by `pi` before computing its sine.</param>
  /// <returns>The sine of `x` multiplied-by `pi`.</returns>
  public static TSelf SinPi(TSelf x);

  /// <summary>Computes the tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose tangent is to be computed.</param>
  /// <returns>The tangent of `x`.</returns>
  public static TSelf Tan(TSelf x);

  /// <summary>Computes the tangent of a value that has been multipled by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, that is multipled by `pi` before computing its tangent.</param>
  /// <returns>The tangent of `x` multiplied-by `pi`.</returns>
  public static TSelf TanPi(TSelf x);
}
