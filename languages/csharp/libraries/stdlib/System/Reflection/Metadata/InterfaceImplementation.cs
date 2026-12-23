using System.Reflection.Metadata;

/// <summary>Use `InterfaceImplementation` from `System.Reflection.Metadata.InterfaceImplementation`.</summary>
public struct InterfaceImplementation {

  /// <summary>Gets the interface that is implemented (`System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle`, or `System.Reflection.Metadata.TypeSpecificationHandle`).</summary>
  public EntityHandle Interface { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
