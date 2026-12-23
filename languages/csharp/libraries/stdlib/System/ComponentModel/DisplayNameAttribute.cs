using System.ComponentModel;

/// <summary>Specifies the display name for a property, event, or public void method that takes no arguments.</summary>
public class DisplayNameAttribute : Attribute {

  /// <summary>Specifies the default value for the `System.ComponentModel.DisplayNameAttribute`. This field is read-only.</summary>
  public static DisplayNameAttribute Default;

  /// <summary>Gets the display name for a property, event, or public void method that takes no arguments stored in this attribute.</summary>
  /// <returns>The display name.</returns>
  public string DisplayName { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DisplayNameAttribute` class.</summary>
  public DisplayNameAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.DisplayNameAttribute` class using the display name.</summary>
  /// <param name="displayName">The display name.</param>
  public DisplayNameAttribute(string displayName);

  /// <summary>Determines whether two `System.ComponentModel.DisplayNameAttribute` instances are equal.</summary>
  /// <param name="obj">The `System.ComponentModel.DisplayNameAttribute` to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.DisplayNameAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Determines if this attribute is the default.</summary>
  /// <returns>`true` if the attribute is the default value for this attribute class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
