using System.Numerics;

/// <summary>Use `IDecimalFloatingPointIeee754` from `System.Numerics.IDecimalFloatingPointIeee754`1`.</summary>
public interface IDecimalFloatingPointIeee754<TSelf> {

  /// <summary>Call `IDecimalFloatingPointIeee754.Quantize(x, y)` to obtain a `TSelf` value.</summary>
  public static TSelf Quantize(TSelf x, TSelf y);

  /// <summary>Call `IDecimalFloatingPointIeee754.GetQuantum(x)` to obtain a `TSelf` value.</summary>
  public static TSelf GetQuantum(TSelf x);

  /// <summary>Call `IDecimalFloatingPointIeee754.HaveSameQuantum(x, y)` to obtain a `bool` value.</summary>
  public static bool HaveSameQuantum(TSelf x, TSelf y);
}
