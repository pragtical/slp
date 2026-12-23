using System.Runtime.CompilerServices;

/// <summary>Indicates the language version of the ref safety rules used when the module was compiled.</summary>
public class RefSafetyRulesAttribute : Attribute {

  /// <summary>Gets the language version of the ref safety rules used when the module was compiled.</summary>
  public int Version { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.RefSafetyRulesAttribute` class.</summary>
  /// <param name="version">The language version of the ref safety rules used when the module was compiled.</param>
  public RefSafetyRulesAttribute(int version);
}
