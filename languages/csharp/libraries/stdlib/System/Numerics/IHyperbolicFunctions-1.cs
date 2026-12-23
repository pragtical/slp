using System.Numerics;

/// <summary>Defines support for hyperbolic functions.</summary>
public interface IHyperbolicFunctions<TSelf> {

  /// <summary>Computes the hyperbolic arc-cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic arc-cosine is to be computed.</param>
  /// <returns>The hyperbolic arc-cosine of `x`.</returns>
  public static TSelf Acosh(TSelf x);

  /// <summary>Computes the hyperbolic arc-sine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic arc-sine is to be computed.</param>
  /// <returns>The hyperbolic arc-sine of `x`.</returns>
  public static TSelf Asinh(TSelf x);

  /// <summary>Computes the hyperbolic arc-tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic arc-tangent is to be computed.</param>
  /// <returns>The hyperbolic arc-tangent of `x`.</returns>
  public static TSelf Atanh(TSelf x);

  /// <summary>Computes the hyperbolic cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic cosine is to be computed.</param>
  /// <returns>The hyperbolic cosine of `x`.</returns>
  public static TSelf Cosh(TSelf x);

  /// <summary>Computes the hyperbolic sine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic sine is to be computed.</param>
  /// <returns>The hyperbolic sine of `x`.</returns>
  public static TSelf Sinh(TSelf x);

  /// <summary>Computes the hyperbolic tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic tangent is to be computed.</param>
  /// <returns>The hyperbolic tangent of `x`.</returns>
  public static TSelf Tanh(TSelf x);
}
