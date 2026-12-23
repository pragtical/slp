using System.Diagnostics.Contracts;

/// <summary>Indicates that a type or method is pure, that is, it does not make any visible state changes.</summary>
public class PureAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Diagnostics.Contracts.PureAttribute` class.</summary>
  public PureAttribute();
}
