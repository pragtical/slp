using System.Runtime.CompilerServices;

/// <summary>Defines a constant value that a compiler can persist for a field or method parameter.</summary>
public class CustomConstantAttribute : Attribute {

  /// <summary>Gets the constant value stored by this attribute.</summary>
  /// <returns>The constant value stored by this attribute.</returns>
  public object Value { get; }
}
