using System.Reflection.Metadata;

/// <summary>Use `GenericParameter` from `System.Reflection.Metadata.GenericParameter`.</summary>
public struct GenericParameter {

  /// <summary>Gets the attributes specifying variance and constraints.</summary>
  public GenericParameterAttributes Attributes { get; }

  /// <summary>Gets the zero-based index of the parameter within the declaring generic type or method declaration.</summary>
  public int Index { get; }

  /// <summary>Gets the name of the generic parameter.</summary>
  public StringHandle Name { get; }

  /// <summary>Gets a `System.Reflection.Metadata.TypeDefinitionHandle` or `System.Reflection.Metadata.MethodDefinitionHandle` that represents the parent of this generic parameter.</summary>
  public EntityHandle Parent { get; }

  /// <summary>Call `GetConstraints()` to obtain a `GenericParameterConstraintHandleCollection` value.</summary>
  public GenericParameterConstraintHandleCollection GetConstraints();

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
