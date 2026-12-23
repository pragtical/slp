using System.ComponentModel;

/// <summary>Indicates whether the name of the associated property is displayed with parentheses in the Properties window. This class cannot be inherited.</summary>
public class ParenthesizePropertyNameAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.ComponentModel.ParenthesizePropertyNameAttribute` class with a default value that indicates that the associated property should not be shown with parentheses. This field is read-only.</summary>
  public static ParenthesizePropertyNameAttribute Default;

  /// <summary>Gets a value indicating whether the Properties window displays the name of the property in parentheses in the Properties window.</summary>
  /// <returns>`true` if the property is displayed with parentheses; otherwise, `false`.</returns>
  public bool NeedParenthesis { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ParenthesizePropertyNameAttribute` class that indicates that the associated property should not be shown with parentheses.</summary>
  public ParenthesizePropertyNameAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.ParenthesizePropertyNameAttribute` class, using the specified value to indicate whether the attribute is displayed with parentheses.</summary>
  /// <param name="needParenthesis">`true` if the name should be enclosed in parentheses; otherwise, `false`.</param>
  public ParenthesizePropertyNameAttribute(bool needParenthesis);

  /// <summary>Compares the specified object to this object and tests for equality.</summary>
  /// <returns>`true` if equal; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Gets the hash code for this object.</summary>
  /// <returns>The hash code for the object the attribute belongs to.</returns>
  public int GetHashCode();

  /// <summary>Gets a value indicating whether the current value of the attribute is the default value for the attribute.</summary>
  /// <returns>`true` if the current value of the attribute is the default value of the attribute; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
