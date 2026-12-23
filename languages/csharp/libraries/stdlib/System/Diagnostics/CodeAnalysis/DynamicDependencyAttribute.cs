using System.Diagnostics.CodeAnalysis;

/// <summary>States a dependency that one member has on another.</summary>
public class DynamicDependencyAttribute : Attribute {

  /// <summary>Gets the assembly name of the specified type.</summary>
  public string AssemblyName { get; }

  /// <summary>Gets or sets the condition in which the dependency is applicable.</summary>
  public string Condition { get; set; }

  /// <summary>Gets the signature of the member depended on.</summary>
  public string MemberSignature { get; }

  /// <summary>Gets the types of the members that are depended on, for example, fields and properties.</summary>
  public DynamicallyAccessedMemberTypes MemberTypes { get; }

  /// <summary>Gets the `System.Type` containing the specified member.</summary>
  public Type Type { get; }

  /// <summary>Gets the full name of the type containing the specified member.</summary>
  public string TypeName { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.DynamicDependencyAttribute` class with the specified types of members on a type in an assembly.</summary>
  /// <param name="memberTypes">The types of members depended on.</param>
  /// <param name="typeName">The full name of the type containing the specified members.</param>
  /// <param name="assemblyName">The assembly name of the type containing the specified members.</param>
  public DynamicDependencyAttribute(DynamicallyAccessedMemberTypes memberTypes, string typeName, string assemblyName);

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.DynamicDependencyAttribute` class with the specified types of members on a `System.Type`.</summary>
  /// <param name="memberTypes">The types of members depended on.</param>
  /// <param name="type">The type that contains the specified members.</param>
  public DynamicDependencyAttribute(DynamicallyAccessedMemberTypes memberTypes, Type type);

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.DynamicDependencyAttribute` class with the specified signature of a member on the same type as the consumer.</summary>
  /// <param name="memberSignature">The signature of the member depended on.</param>
  public DynamicDependencyAttribute(string memberSignature);

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.DynamicDependencyAttribute` class with the specified signature of a member on a type in an assembly.</summary>
  /// <param name="memberSignature">The signature of the member depended on.</param>
  /// <param name="typeName">The full name of the type containing the specified member.</param>
  /// <param name="assemblyName">The assembly name of the type containing the specified member.</param>
  public DynamicDependencyAttribute(string memberSignature, string typeName, string assemblyName);

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.DynamicDependencyAttribute` class with the specified signature of a member on a `System.Type`.</summary>
  /// <param name="memberSignature">The signature of the member depended on.</param>
  /// <param name="type">The type that contains `memberSignature`.</param>
  public DynamicDependencyAttribute(string memberSignature, Type type);
}
