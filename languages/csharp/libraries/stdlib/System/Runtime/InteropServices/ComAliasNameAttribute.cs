using System.Runtime.InteropServices;

/// <summary>Indicates the COM alias for a parameter or field type.</summary>
public class ComAliasNameAttribute : Attribute {

  /// <summary>Gets the alias for the field or parameter as found in the type library when it was imported.</summary>
  /// <returns>The alias for the field or parameter as found in the type library when it was imported.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ComAliasNameAttribute` class with the alias for the attributed field or parameter.</summary>
  /// <param name="alias">The alias for the field or parameter as found in the type library when it was imported.</param>
  public ComAliasNameAttribute(string alias);
}
