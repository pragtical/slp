using System.Reflection.Metadata;

/// <summary>Represents a typed argument for a custom metadata attribute.</summary>
public struct CustomAttributeTypedArgument<TType> {

  /// <summary>Gets the type of the argument.</summary>
  /// <returns>The argument type.</returns>
  public TType Type { get; }

  /// <summary>Gets the value of the argument.</summary>
  /// <returns>The argument value.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.CustomAttributeTypedArgument` structure using the specified argument type and value.</summary>
  /// <param name="type">The type of the argument.</param>
  /// <param name="value">The argument value.</param>
  public CustomAttributeTypedArgument(TType type, object value);
}
