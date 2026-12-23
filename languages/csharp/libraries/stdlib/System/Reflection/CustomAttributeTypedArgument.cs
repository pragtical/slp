using System.Reflection;

/// <summary>Represents an argument of a custom attribute in the reflection-only context, or an element of an array argument.</summary>
public struct CustomAttributeTypedArgument {

  /// <summary>Gets the type of the argument or of the array argument element.</summary>
  /// <returns>A `System.Type` object representing the type of the argument or of the array element.</returns>
  public Type ArgumentType { get; }

  /// <summary>Gets the value of the argument for a simple argument or for an element of an array argument; gets a collection of values for an array argument.</summary>
  /// <returns>An object that represents the value of the argument or element, or a generic `System.Collections.ObjectModel.ReadOnlyCollection` of `System.Reflection.CustomAttributeTypedArgument` objects that represent the values of an array-type argument.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.CustomAttributeTypedArgument` class with the specified value.</summary>
  /// <param name="value">The value of the custom attribute argument.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public CustomAttributeTypedArgument(object value);

  /// <summary>Initializes a new instance of the `System.Reflection.CustomAttributeTypedArgument` class with the specified type and value.</summary>
  /// <param name="argumentType">The type of the custom attribute argument.</param>
  /// <param name="value">The value of the custom attribute argument.</param>
  /// <exception cref="T:System.ArgumentNullException">`argumentType` is `null`.</exception>
  public CustomAttributeTypedArgument(Type argumentType, object value);

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">Another object to compare to.</param>
  /// <returns>`true` if `obj` and this instance are the same type and represent the same value; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(CustomAttributeTypedArgument other);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer that is the hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Returns a string consisting of the argument name, the equal sign, and a string representation of the argument value.</summary>
  /// <returns>A string consisting of the argument name, the equal sign, and a string representation of the argument value.</returns>
  public string ToString();
}
