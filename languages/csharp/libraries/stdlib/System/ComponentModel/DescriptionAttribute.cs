using System.ComponentModel;

/// <summary>Specifies a description for a property or event.</summary>
public class DescriptionAttribute : Attribute {

  /// <summary>Specifies the default value for the `System.ComponentModel.DescriptionAttribute`, which is an empty string (""). This `static` field is read-only.</summary>
  public static DescriptionAttribute Default;

  /// <summary>Gets the description stored in this attribute.</summary>
  /// <returns>The description stored in this attribute.</returns>
  public string Description { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DescriptionAttribute` class with no parameters.</summary>
  public DescriptionAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.DescriptionAttribute` class with a description.</summary>
  /// <param name="description">The description text.</param>
  public DescriptionAttribute(string description);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.DescriptionAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns a value indicating whether this is the default `System.ComponentModel.DescriptionAttribute` instance.</summary>
  /// <returns>`true`, if this is the default `System.ComponentModel.DescriptionAttribute` instance; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
