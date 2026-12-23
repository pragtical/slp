using System.Numerics;

/// <summary>Defines support for logarithmic functions.</summary>
public interface ILogarithmicFunctions<TSelf> {

  /// <summary>Computes the natural (`base-E` logarithm of a value.</summary>
  /// <param name="x">The value whose natural logarithm is to be computed.</param>
  /// <returns>The natural logarithm of `x`.</returns>
  public static TSelf Log(TSelf x);

  /// <summary>Computes the logarithm of a value in the specified base.</summary>
  /// <param name="x">The value whose logarithm is to be computed.</param>
  /// <param name="newBase">The base in which the logarithm is to be computed.</param>
  /// <returns>The base-`newBase` logarithm of `x`.</returns>
  public static TSelf Log(TSelf x, TSelf newBase);

  /// <summary>Computes the base-10 logarithm of a value.</summary>
  /// <param name="x">The value whose base-10 logarithm is to be computed.</param>
  /// <returns>The base-10 logarithm of `x`.</returns>
  public static TSelf Log10(TSelf x);

  /// <summary>Computes the base-10 logarithm of a value plus one.</summary>
  /// <param name="x">The value to which one is added before computing the base-10 logarithm.</param>
  /// <returns>`log`10`(`x` + 1)`</returns>
  public static TSelf Log10P1(TSelf x);

  /// <summary>Computes the base-2 logarithm of a value.</summary>
  /// <param name="x">The value whose base-2 logarithm is to be computed.</param>
  /// <returns>The base-2 logarithm of `x`.</returns>
  public static TSelf Log2(TSelf x);

  /// <summary>Computes the base-2 logarithm of a value plus one.</summary>
  /// <param name="x">The value to which one is added before computing the base-2 logarithm.</param>
  /// <returns>`log`2`(`x` + 1)`</returns>
  public static TSelf Log2P1(TSelf x);

  /// <summary>Computes the natural (`base-E`) logarithm of a value plus one.</summary>
  /// <param name="x">The value to which one is added before computing the natural logarithm.</param>
  /// <returns>`log`e`(`x` + 1)`</returns>
  public static TSelf LogP1(TSelf x);
}
