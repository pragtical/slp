using System.Numerics;

/// <summary>Defines a mechanism for getting the minimum and maximum value of a type.</summary>
public interface IMinMaxValue<TSelf> {

  /// <summary>Gets the maximum value of the current type.</summary>
  public static TSelf MaxValue { get; }

  /// <summary>Gets the minimum value of the current type.</summary>
  public static TSelf MinValue { get; }
}
