using System.Reflection.Metadata;

/// <summary>Use `GenericParameterConstraint` from `System.Reflection.Metadata.GenericParameterConstraint`.</summary>
public struct GenericParameterConstraint {

  /// <summary>Gets the constrained `System.Reflection.Metadata.GenericParameterHandle`.</summary>
  public GenericParameterHandle Parameter { get; }

  /// <summary>Gets a handle (`System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, or `System.Reflection.Metadata.TypeSpecificationHandle`) specifying from which type this generic parameter is constrained to derive, or which interface this generic parameter is constrained to implement.</summary>
  /// <returns>An `System.Reflection.Metadata.EntityHandle` instance.</returns>
  public EntityHandle Type { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
