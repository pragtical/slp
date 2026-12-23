using System.Runtime.CompilerServices;

/// <summary>Represents an attribute that's used to mark extension members and associate them with a specific marker type (which provides detailed information about an extension block and its receiver parameter). ``</summary>
public class ExtensionMarkerAttribute : Attribute {

  /// <summary>The name of the marker type this extension member is associated with.</summary>
  public string Name { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.ExtensionMarkerAttribute` class.</summary>
  /// <param name="name">The name of the marker type this extension member is associated with.</param>
  public ExtensionMarkerAttribute(string name);
}
