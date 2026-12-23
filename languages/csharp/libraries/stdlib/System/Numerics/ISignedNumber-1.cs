using System.Numerics;

/// <summary>Defines a number type that can represent both positive and negative values.</summary>
public interface ISignedNumber<TSelf> {

  /// <summary>Gets the value `-1` for the type.</summary>
  public static TSelf NegativeOne { get; }
}
