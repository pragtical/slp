using System.ComponentModel;

/// <summary>Indicates that an object's text representation is obscured by characters such as asterisks. This class cannot be inherited.</summary>
public class PasswordPropertyTextAttribute : Attribute {

  /// <summary>Specifies the default value for the `System.ComponentModel.PasswordPropertyTextAttribute`.</summary>
  public static PasswordPropertyTextAttribute Default;

  /// <summary>Specifies that a text property is not used as a password. This `static` (`Shared` in Visual Basic) field is read-only.</summary>
  public static PasswordPropertyTextAttribute No;

  /// <summary>Specifies that a text property is used as a password. This `static` (`Shared` in Visual Basic) field is read-only.</summary>
  public static PasswordPropertyTextAttribute Yes;

  /// <summary>Gets a value indicating if the property for which the `System.ComponentModel.PasswordPropertyTextAttribute` is defined should be shown as password text.</summary>
  /// <returns>`true` if the property should be shown as password text; otherwise, `false`.</returns>
  public bool Password { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.PasswordPropertyTextAttribute` class.</summary>
  public PasswordPropertyTextAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.PasswordPropertyTextAttribute` class, optionally showing password text.</summary>
  /// <param name="password">`true` to indicate that the property should be shown as password text; otherwise, `false`. The default is `false`.</param>
  public PasswordPropertyTextAttribute(bool password);

  /// <summary>Determines whether two `System.ComponentModel.PasswordPropertyTextAttribute` instances are equal.</summary>
  /// <param name="o">The `System.ComponentModel.PasswordPropertyTextAttribute` to compare with the current `System.ComponentModel.PasswordPropertyTextAttribute`.</param>
  /// <returns>`true` if the specified `System.ComponentModel.PasswordPropertyTextAttribute` is equal to the current `System.ComponentModel.PasswordPropertyTextAttribute`; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.PasswordPropertyTextAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Returns an indication whether the value of this instance is the default value.</summary>
  /// <returns>`true` if this instance is the default attribute for the class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
