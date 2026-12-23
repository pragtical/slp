using System.Diagnostics.CodeAnalysis;

/// <summary>Specifies that an output may be `null` even if the corresponding type disallows it.</summary>
public class MaybeNullAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.MaybeNullAttribute` class.</summary>
  public MaybeNullAttribute();
}
