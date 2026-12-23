using System.ComponentModel;

/// <summary>Specifies whether a property or parameter should be localized. This class cannot be inherited.</summary>
public class LocalizableAttribute : Attribute {

  /// <summary>Specifies the default value, which is `System.ComponentModel.LocalizableAttribute.No`. This `static` field is read-only.</summary>
  public static LocalizableAttribute Default;

  /// <summary>Specifies that a property should not be localized. This `static` field is read-only.</summary>
  public static LocalizableAttribute No;

  /// <summary>Specifies that a property should be localized. This `static` field is read-only.</summary>
  public static LocalizableAttribute Yes;

  /// <summary>Gets a value indicating whether a property should be localized.</summary>
  /// <returns>`true` if a property should be localized; otherwise, `false`.</returns>
  public bool IsLocalizable { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.LocalizableAttribute` class.</summary>
  /// <param name="isLocalizable">`true` if a property should be localized; otherwise, `false`.</param>
  public LocalizableAttribute(bool isLocalizable);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.LocalizableAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.LocalizableAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Determines if this attribute is the default.</summary>
  /// <returns>`true` if the attribute is the default value for this attribute class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
