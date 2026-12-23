using System.Diagnostics.CodeAnalysis;

/// <summary>Indicates that the specified method parameter expects a constant.</summary>
public class ConstantExpectedAttribute : Attribute {

  /// <summary>Gets or sets the maximum bound of the expected constant, inclusive.</summary>
  public object Max { get; set; }

  /// <summary>Gets or sets the minimum bound of the expected constant, inclusive.</summary>
  public object Min { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.ConstantExpectedAttribute` class.</summary>
  public ConstantExpectedAttribute();
}
