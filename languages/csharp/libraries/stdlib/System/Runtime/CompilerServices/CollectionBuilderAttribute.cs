using System.Runtime.CompilerServices;

/// <summary>Use `CollectionBuilderAttribute` from `System.Runtime.CompilerServices.CollectionBuilderAttribute`.</summary>
public class CollectionBuilderAttribute : Attribute {

  /// <summary>Gets the type of the builder to use to construct the collection.</summary>
  public Type BuilderType { get; }

  /// <summary>Gets the name of the method on the builder to use to construct the collection.</summary>
  public string MethodName { get; }

  /// <summary>Initializes a new instance of `System.Runtime.CompilerServices.CollectionBuilderAttribute` that refers to the `methodName` method on the `builderType` type.</summary>
  /// <param name="builderType">The type of the builder to use to construct the collection.</param>
  /// <param name="methodName">The name of the method on the builder to use to construct the collection.</param>
  public CollectionBuilderAttribute(Type builderType, string methodName);
}
