using System.Diagnostics.CodeAnalysis;

/// <summary>Specifies that the attributed code should be excluded from code coverage information.</summary>
public class ExcludeFromCodeCoverageAttribute : Attribute {

  /// <summary>Gets or sets the justification for excluding the member from code coverage.</summary>
  public string Justification { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.ExcludeFromCodeCoverageAttribute` class.</summary>
  public ExcludeFromCodeCoverageAttribute();
}
