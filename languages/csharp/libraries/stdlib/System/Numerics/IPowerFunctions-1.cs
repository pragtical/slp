using System.Numerics;

/// <summary>Defines support for power functions.</summary>
public interface IPowerFunctions<TSelf> {

  /// <summary>Computes a value raised to a given power.</summary>
  /// <param name="x">The value that is raised to the power of `x`.</param>
  /// <param name="y">The power to which `x` is raised.</param>
  /// <returns>`x` raised to the power of `y`.</returns>
  public static TSelf Pow(TSelf x, TSelf y);
}
