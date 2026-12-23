using System.Reflection.Metadata;

/// <summary>Use `TypeNameParseOptions` from `System.Reflection.Metadata.TypeNameParseOptions`.</summary>
public class TypeNameParseOptions {

  /// <summary>Gets or sets the maximum `System.Reflection.Metadata.TypeName.GetNodeCount` that the parser can handle.</summary>
  /// <returns>The maximum number of nodes that the parser can handle. The default is 20.</returns>
  public int MaxNodes { get; set; }

  /// <summary>Call `new TypeNameParseOptions()`.</summary>
  public TypeNameParseOptions();
}
