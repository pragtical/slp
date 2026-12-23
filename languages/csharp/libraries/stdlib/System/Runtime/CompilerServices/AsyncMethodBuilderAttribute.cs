using System.Runtime.CompilerServices;

/// <summary>Indicates the type of the async method builder that should be used by a language compiler to build the attributed type when used as the return type of an async method.</summary>
public class AsyncMethodBuilderAttribute : Attribute {

  /// <summary>Gets the type of the associated builder.</summary>
  /// <returns>The type of the associated builder.</returns>
  public Type BuilderType { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.AsyncMethodBuilderAttribute` class.</summary>
  /// <param name="builderType">The type of the associated builder.</param>
  public AsyncMethodBuilderAttribute(Type builderType);
}
