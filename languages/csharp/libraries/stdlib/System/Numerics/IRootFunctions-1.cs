using System.Numerics;

/// <summary>Defines support for root functions.</summary>
public interface IRootFunctions<TSelf> {

  /// <summary>Computes the cube-root of a value.</summary>
  /// <param name="x">The value whose cube-root is to be computed.</param>
  /// <returns>The cube-root of `x`.</returns>
  public static TSelf Cbrt(TSelf x);

  /// <summary>Computes the hypotenuse given two values representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The value to square and add to `y`.</param>
  /// <param name="y">The value to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static TSelf Hypot(TSelf x, TSelf y);

  /// <summary>Computes the n-th root of a value.</summary>
  /// <param name="x">The value whose `n`-th root is to be computed.</param>
  /// <param name="n">The degree of the root to be computed.</param>
  /// <returns>The `n`-th root of `x`.</returns>
  public static TSelf RootN(TSelf x, int n);

  /// <summary>Computes the square-root of a value.</summary>
  /// <param name="x">The value whose square-root is to be computed.</param>
  /// <returns>The square-root of `x`.</returns>
  public static TSelf Sqrt(TSelf x);
}
