using System.Reflection.Metadata;

/// <summary>Represents a custom attribute of the type specified by `TType`.</summary>
public struct CustomAttributeValue<TType> {

  /// <summary>Gets the fixed arguments for the custom attribute.</summary>
  /// <returns>An immutable array of arguments.</returns>
  public ImmutableArray<CustomAttributeTypedArgument<TType>> FixedArguments { get; }

  /// <summary>Gets the named arguments for the custom attribute value.</summary>
  /// <returns>An immutable array of arguments.</returns>
  public ImmutableArray<CustomAttributeNamedArgument<TType>> NamedArguments { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.CustomAttributeValue` structure using the specified fixed arguments and named arguments.</summary>
  /// <param name="fixedArguments">The fixed arguments.</param>
  /// <param name="namedArguments">The named arguments.</param>
  public CustomAttributeValue(ImmutableArray<CustomAttributeTypedArgument<TType>> fixedArguments, ImmutableArray<CustomAttributeNamedArgument<TType>> namedArguments);
}
