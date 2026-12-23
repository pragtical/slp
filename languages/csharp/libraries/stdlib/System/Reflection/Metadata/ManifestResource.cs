using System.Reflection.Metadata;

/// <summary>Use `ManifestResource` from `System.Reflection.Metadata.ManifestResource`.</summary>
public struct ManifestResource {

  /// <summary>Gets the manifest resource attributes.</summary>
  /// <returns>A bitwise combination of the enumeration values that specify the manifest resource attributes.</returns>
  public ManifestResourceAttributes Attributes { get; }

  /// <summary>Gets the implementation entity handle.</summary>
  /// <returns>An EntityHandle instance. If the `System.Reflection.Metadata.EntityHandle.IsNil` property is `true`, the returned handle will have default values.</returns>
  public EntityHandle Implementation { get; }

  /// <summary>Gets the resource name.</summary>
  /// <returns>The resource name.</returns>
  public StringHandle Name { get; }

  /// <summary>Gets the byte offset within the referenced file at which this resource record begins.</summary>
  /// <returns>The byte offset within the referenced file at which this resource record begins.</returns>
  public long Offset { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
