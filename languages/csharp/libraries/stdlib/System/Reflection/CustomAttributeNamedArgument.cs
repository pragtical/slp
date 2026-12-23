using System.Reflection;

/// <summary>Represents a named argument of a custom attribute in the reflection-only context.</summary>
public struct CustomAttributeNamedArgument {

  /// <summary>Gets a value that indicates whether the named argument is a field.</summary>
  /// <returns>`true` if the named argument is a field; otherwise, `false`.</returns>
  public bool IsField { get; }

  /// <summary>Gets the attribute member that would be used to set the named argument.</summary>
  /// <returns>The attribute member that would be used to set the named argument.</returns>
  public MemberInfo MemberInfo { get; }

  /// <summary>Gets the name of the attribute member that would be used to set the named argument.</summary>
  /// <returns>The name of the attribute member that would be used to set the named argument.</returns>
  public string MemberName { get; }

  /// <summary>Gets a `System.Reflection.CustomAttributeTypedArgument` structure that can be used to obtain the type and value of the current named argument.</summary>
  /// <returns>A structure that can be used to obtain the type and value of the current named argument.</returns>
  public CustomAttributeTypedArgument TypedValue { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.CustomAttributeNamedArgument` class, which represents the specified field or property of the custom attribute, and specifies the value of the field or property.</summary>
  /// <param name="memberInfo">A field or property of the custom attribute. The new `System.Reflection.CustomAttributeNamedArgument` object represents this member and its value.</param>
  /// <param name="value">The value of the field or property of the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`memberInfo` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`memberInfo` is not a field or property of the custom attribute.</exception>
  public CustomAttributeNamedArgument(MemberInfo memberInfo, object value);

  /// <summary>Initializes a new instance of the `System.Reflection.CustomAttributeNamedArgument` class, which represents the specified field or property of the custom attribute, and specifies a `System.Reflection.CustomAttributeTypedArgument` object that describes the type and value of the field or property.</summary>
  /// <param name="memberInfo">A field or property of the custom attribute. The new `System.Reflection.CustomAttributeNamedArgument` object represents this member and its value.</param>
  /// <param name="typedArgument">An object that describes the type and value of the field or property.</param>
  /// <exception cref="T:System.ArgumentNullException">`memberInfo` is `null`.</exception>
  public CustomAttributeNamedArgument(MemberInfo memberInfo, CustomAttributeTypedArgument typedArgument);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(CustomAttributeNamedArgument other);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that consists of the argument name, the equal sign, and a string representation of the argument value.</summary>
  /// <returns>A string that consists of the argument name, the equal sign, and a string representation of the argument value.</returns>
  public string ToString();
}
