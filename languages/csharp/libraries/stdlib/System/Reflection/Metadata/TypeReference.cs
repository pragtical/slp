using System.Reflection.Metadata;

/// <summary>Use `TypeReference` from `System.Reflection.Metadata.TypeReference`.</summary>
public struct TypeReference {

  /// <summary>Gets the name of the target type.</summary>
  /// <returns>The name of the target type.</returns>
  public StringHandle Name { get; }

  /// <summary>Gets the full name of the namespace where the target type is defined.</summary>
  /// <returns>The full name of the namespace where the target type is defined, or a handle whose the `System.Reflection.Metadata.StringHandle.IsNil` property is `true` if the type is nested or defined in a root namespace.</returns>
  public StringHandle Namespace { get; }

  /// <summary>Gets the resolution scope in which the target type is defined and is uniquely identified by the specified `System.Reflection.Metadata.TypeReference.Namespace` and `System.Reflection.Metadata.TypeReference.Name`.</summary>
  /// <returns>The resolution scope in which the target type is uniquely defined.</returns>
  public EntityHandle ResolutionScope { get; }
}
