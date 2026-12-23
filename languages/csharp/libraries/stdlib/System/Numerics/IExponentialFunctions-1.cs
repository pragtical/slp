using System.Numerics;

/// <summary>Defines support for exponential functions.</summary>
public interface IExponentialFunctions<TSelf> {

  /// <summary>Computes `E` raised to a given power.</summary>
  /// <param name="x">The power to which `E` is raised.</param>
  /// <returns>`E` raised to the power of `x`.</returns>
  public static TSelf Exp(TSelf x);

  /// <summary>Computes `10` raised to a given power.</summary>
  /// <param name="x">The power to which `10` is raised.</param>
  /// <returns>`10``x```</returns>
  public static TSelf Exp10(TSelf x);

  /// <summary>Computes `10` raised to a given power and subtracts one.</summary>
  /// <param name="x">The power to which `10` is raised.</param>
  /// <returns>`10``x`` - 1`</returns>
  public static TSelf Exp10M1(TSelf x);

  /// <summary>Computes `2` raised to a given power.</summary>
  /// <param name="x">The power to which `2` is raised.</param>
  /// <returns>`2``x```</returns>
  public static TSelf Exp2(TSelf x);

  /// <summary>Computes `2` raised to a given power and subtracts one.</summary>
  /// <param name="x">The power to which `2` is raised.</param>
  /// <returns>`2``x`` - 1`</returns>
  public static TSelf Exp2M1(TSelf x);

  /// <summary>Computes `E` raised to a given power and subtracts one.</summary>
  /// <param name="x">The power to which `E` is raised.</param>
  /// <returns>`E``x`` - 1`</returns>
  public static TSelf ExpM1(TSelf x);
}
