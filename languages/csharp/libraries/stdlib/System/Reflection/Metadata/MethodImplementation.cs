using System.Reflection.Metadata;

/// <summary>Use `MethodImplementation` from `System.Reflection.Metadata.MethodImplementation`.</summary>
public struct MethodImplementation {

  /// <summary>Access the `EntityHandle` property `MethodImplementation.MethodBody`.</summary>
  public EntityHandle MethodBody { get; }

  /// <summary>Access the `EntityHandle` property `MethodImplementation.MethodDeclaration`.</summary>
  public EntityHandle MethodDeclaration { get; }

  /// <summary>Access the `TypeDefinitionHandle` property `MethodImplementation.Type`.</summary>
  public TypeDefinitionHandle Type { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
