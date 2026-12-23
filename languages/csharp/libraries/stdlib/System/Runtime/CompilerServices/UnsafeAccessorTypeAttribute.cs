using System.Runtime.CompilerServices;

/// <summary>Provides access to an inaccessible type.</summary>
public class UnsafeAccessorTypeAttribute : Attribute {

  /// <summary>Fully qualified or partially qualified type name to target.</summary>
  public string TypeName { get; }

  /// <summary>Instantiates an `System.Runtime.CompilerServices.UnsafeAccessorTypeAttribute` providing access to a type supplied by `typeName`.</summary>
  /// <param name="typeName">A fully qualified or partially qualified type name.</param>
  public UnsafeAccessorTypeAttribute(string typeName);
}
