using System.ComponentModel;

/// <summary>Specifies that this property can be combined with properties belonging to other objects in a Properties window.</summary>
public class MergablePropertyAttribute : Attribute {

  /// <summary>Specifies the default value, which is `System.ComponentModel.MergablePropertyAttribute.Yes`, that is a property can be combined with properties belonging to other objects in a Properties window. This `static` field is read-only.</summary>
  public static MergablePropertyAttribute Default;

  /// <summary>Specifies that a property cannot be combined with properties belonging to other objects in a Properties window. This `static` field is read-only.</summary>
  public static MergablePropertyAttribute No;

  /// <summary>Specifies that a property can be combined with properties belonging to other objects in a Properties window. This `static` field is read-only.</summary>
  public static MergablePropertyAttribute Yes;

  /// <summary>Gets a value indicating whether this property can be combined with properties belonging to other objects in a Properties window.</summary>
  /// <returns>`true` if this property can be combined with properties belonging to other objects in a Properties window; otherwise, `false`.</returns>
  public bool AllowMerge { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.MergablePropertyAttribute` class.</summary>
  /// <param name="allowMerge">`true` if this property can be combined with properties belonging to other objects in a Properties window; otherwise, `false`.</param>
  public MergablePropertyAttribute(bool allowMerge);

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">Another object to compare to.</param>
  /// <returns>`true` if `obj` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.MergablePropertyAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Determines if this attribute is the default.</summary>
  /// <returns>`true` if the attribute is the default value for this attribute class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
