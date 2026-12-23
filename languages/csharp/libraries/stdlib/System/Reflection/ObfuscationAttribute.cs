using System.Reflection;

/// <summary>Instructs obfuscation tools to take the specified actions for an assembly, type, or member.</summary>
public class ObfuscationAttribute : Attribute {

  /// <summary>Gets or sets a `System.Boolean` value indicating whether the attribute of a type is to apply to the members of the type.</summary>
  /// <returns>`true` if the attribute is to apply to the members of the type; otherwise, `false`. The default is `true`.</returns>
  public bool ApplyToMembers { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value indicating whether the obfuscation tool should exclude the type or member from obfuscation.</summary>
  /// <returns>`true` if the type or member to which this attribute is applied should be excluded from obfuscation; otherwise, `false`. The default is `true`.</returns>
  public bool Exclude { get; set; }

  /// <summary>Gets or sets a string value that is recognized by the obfuscation tool, and which specifies processing options.</summary>
  /// <returns>A string value that is recognized by the obfuscation tool, and which specifies processing options. The default is "all".</returns>
  public string Feature { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value indicating whether the obfuscation tool should remove this attribute after processing.</summary>
  /// <returns>`true` if an obfuscation tool should remove the attribute after processing; otherwise, `false`. The default is `true`.</returns>
  public bool StripAfterObfuscation { get; set; }

  /// <summary>Initializes a new instance of the `System.Reflection.ObfuscationAttribute` class.</summary>
  public ObfuscationAttribute();
}
