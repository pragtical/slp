using System.ComponentModel;

/// <summary>Specifies whether a property or event should be displayed in a Properties window.</summary>
public class BrowsableAttribute : Attribute {

  /// <summary>Specifies the default value for the `System.ComponentModel.BrowsableAttribute`, which is `System.ComponentModel.BrowsableAttribute.Yes`. This `static` field is read-only.</summary>
  public static BrowsableAttribute Default;

  /// <summary>Specifies that a property or event cannot be modified at design time. This `static` field is read-only.</summary>
  public static BrowsableAttribute No;

  /// <summary>Specifies that a property or event can be modified at design time. This `static` field is read-only.</summary>
  public static BrowsableAttribute Yes;

  /// <summary>Gets a value indicating whether an object is browsable.</summary>
  /// <returns>`true` if the object is browsable; otherwise, `false`.</returns>
  public bool Browsable { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.BrowsableAttribute` class.</summary>
  /// <param name="browsable">`true` if a property or event can be modified at design time; otherwise, `false`. The default is `true`.</param>
  public BrowsableAttribute(bool browsable);

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">Another object to compare to.</param>
  /// <returns>`true` if `obj` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Determines if this attribute is the default.</summary>
  /// <returns>`true` if the attribute is the default value for this attribute class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
