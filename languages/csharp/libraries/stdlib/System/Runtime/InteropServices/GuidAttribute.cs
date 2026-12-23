using System.Runtime.InteropServices;

/// <summary>Supplies an explicit `System.Guid` when an automatic GUID is undesirable.</summary>
public class GuidAttribute : Attribute {

  /// <summary>Gets the `System.Guid` of the class.</summary>
  /// <returns>The `System.Guid` of the class.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.GuidAttribute` class with the specified GUID.</summary>
  /// <param name="guid">The `System.Guid` to be assigned.</param>
  public GuidAttribute(string guid);
}
