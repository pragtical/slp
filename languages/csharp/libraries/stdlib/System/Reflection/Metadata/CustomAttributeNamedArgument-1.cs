using System.Reflection.Metadata;

/// <summary>Represents a named argument decoded from a custom attribute signature.</summary>
public struct CustomAttributeNamedArgument<TType> {

  /// <summary>Gets the kind of argument.</summary>
  /// <returns>The argument kind.</returns>
  public CustomAttributeNamedArgumentKind Kind { get; }

  /// <summary>Gets the name of the argument.</summary>
  /// <returns>The argument name.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the argument.</summary>
  /// <returns>The argument type.</returns>
  public TType Type { get; }

  /// <summary>Gets the value of the argument.</summary>
  /// <returns>An object containing the argument value.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.CustomAttributeNamedArgument` structure using the specified name, kind, type, and value.</summary>
  /// <param name="name">The name of the argument.</param>
  /// <param name="kind">The kind of the argument.</param>
  /// <param name="type">The type of the argument.</param>
  /// <param name="value">The value of the argument.</param>
  public CustomAttributeNamedArgument(string name, CustomAttributeNamedArgumentKind kind, TType type, object value);
}
