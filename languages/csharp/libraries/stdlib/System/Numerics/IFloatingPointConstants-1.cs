using System.Numerics;

/// <summary>Defines support for floating-point constants.</summary>
public interface IFloatingPointConstants<TSelf> {

  /// <summary>Gets the mathematical constant `e`.</summary>
  public static TSelf E { get; }

  /// <summary>Gets the mathematical constant `pi`.</summary>
  public static TSelf Pi { get; }

  /// <summary>Gets the mathematical constant `tau`.</summary>
  public static TSelf Tau { get; }
}
