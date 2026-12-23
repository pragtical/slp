using System.Reflection.Metadata;

/// <summary>Use `ExportedType` from `System.Reflection.Metadata.ExportedType`.</summary>
public struct ExportedType {

  /// <summary>Access the `TypeAttributes` property `ExportedType.Attributes`.</summary>
  public TypeAttributes Attributes { get; }

  /// <summary>Gets a handle to resolve the implementation of the target type.</summary>
  /// <returns>````System.Reflection.Metadata.AssemblyFileHandle` representing another module in the assembly.`````System.Reflection.Metadata.AssemblyReferenceHandle` representing another assembly if `System.Reflection.Metadata.ExportedType.IsForwarder` is `true`.`````System.Reflection.Metadata.ExportedTypeHandle` representing the declaring exported type in which this was is nested.```</returns>
  public EntityHandle Implementation { get; }

  /// <summary>Access the `bool` property `ExportedType.IsForwarder`.</summary>
  public bool IsForwarder { get; }

  /// <summary>Gets the name of the target type, or `default` if the type is nested or defined in a root namespace.</summary>
  /// <returns>A `System.Reflection.Metadata.StringHandle` struct instance.</returns>
  public StringHandle Name { get; }

  /// <summary>Gets the full name of the namespace that contains the target type, or `default` if the type is nested or defined in a root namespace.</summary>
  public StringHandle Namespace { get; }

  /// <summary>Gets the definition handle of the namespace where the target type is defined, or `default` if the type is nested or defined in a root namespace.</summary>
  public NamespaceDefinitionHandle NamespaceDefinition { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
