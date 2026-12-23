using System.Runtime.CompilerServices;

/// <summary>Reserved for use by a compiler for tracking metadata. This attribute should not be used by developers in source code.</summary>
public class NullablePublicOnlyAttribute : Attribute {

  /// <summary>Indicates whether metadata for internal members is included.</summary>
  public bool IncludesInternals;

  /// <summary>Initializes the attribute.</summary>
  /// <param name="value">Indicates whether metadata for internal members is included.</param>
  public NullablePublicOnlyAttribute(bool value);
}
