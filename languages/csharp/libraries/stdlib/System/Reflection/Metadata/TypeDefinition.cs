using System.Reflection.Metadata;

/// <summary>Use `TypeDefinition` from `System.Reflection.Metadata.TypeDefinition`.</summary>
public struct TypeDefinition {

  /// <summary>Access the `TypeAttributes` property `TypeDefinition.Attributes`.</summary>
  public TypeAttributes Attributes { get; }

  /// <summary>Gets the base type of the type definition: either `System.Reflection.Metadata.TypeSpecificationHandle`, `System.Reflection.Metadata.TypeReferenceHandle` or `System.Reflection.Metadata.TypeDefinitionHandle`.</summary>
  /// <returns>The base type of the type definition.</returns>
  public EntityHandle BaseType { get; }

  /// <summary>Gets a value that indicates whether this is a nested type.</summary>
  /// <returns>`true` if it is a nested type, `false` otherwise.</returns>
  public bool IsNested { get; }

  /// <summary>Gets the name of the type.</summary>
  /// <returns>The name of the type.</returns>
  public StringHandle Name { get; }

  /// <summary>Gets the full name of the namespace where the type is defined.</summary>
  /// <returns>The full name of the namespace where the type is defined, or a handle whose `System.Reflection.Metadata.StringHandle.IsNil` property is `true` if the type is nested or defined in a root namespace.</returns>
  public StringHandle Namespace { get; }

  /// <summary>Gets the definition handle of the namespace where the type is defined.</summary>
  /// <returns>The definition handle of the namespace where the type is defined, or a handle whose `System.Reflection.Metadata.NamespaceDefinitionHandle.IsNil` property is `true` if the type is nested or defined in a root namespace.</returns>
  public NamespaceDefinitionHandle NamespaceDefinition { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Call `GetDeclarativeSecurityAttributes()` to obtain a `DeclarativeSecurityAttributeHandleCollection` value.</summary>
  public DeclarativeSecurityAttributeHandleCollection GetDeclarativeSecurityAttributes();

  /// <summary>Returns the enclosing type of a specified nested type.</summary>
  /// <returns>The enclosing type of the specified nested type, or a handle a handle whose `System.Reflection.Metadata.TypeDefinitionHandle.IsNil` property is `true` if the type is not nested.</returns>
  public TypeDefinitionHandle GetDeclaringType();

  /// <summary>Call `GetEvents()` to obtain a `EventDefinitionHandleCollection` value.</summary>
  public EventDefinitionHandleCollection GetEvents();

  /// <summary>Call `GetFields()` to obtain a `FieldDefinitionHandleCollection` value.</summary>
  public FieldDefinitionHandleCollection GetFields();

  /// <summary>Call `GetGenericParameters()` to obtain a `GenericParameterHandleCollection` value.</summary>
  public GenericParameterHandleCollection GetGenericParameters();

  /// <summary>Call `GetInterfaceImplementations()` to obtain a `InterfaceImplementationHandleCollection` value.</summary>
  public InterfaceImplementationHandleCollection GetInterfaceImplementations();

  /// <summary>Call `GetLayout()` to obtain a `TypeLayout` value.</summary>
  public TypeLayout GetLayout();

  /// <summary>Call `GetMethodImplementations()` to obtain a `MethodImplementationHandleCollection` value.</summary>
  public MethodImplementationHandleCollection GetMethodImplementations();

  /// <summary>Call `GetMethods()` to obtain a `MethodDefinitionHandleCollection` value.</summary>
  public MethodDefinitionHandleCollection GetMethods();

  /// <summary>Returns an array of types nested in the specified type.</summary>
  /// <returns>An immutable array of type definition handles that represent types nested in the specified type.</returns>
  public ImmutableArray<TypeDefinitionHandle> GetNestedTypes();

  /// <summary>Call `GetProperties()` to obtain a `PropertyDefinitionHandleCollection` value.</summary>
  public PropertyDefinitionHandleCollection GetProperties();
}
