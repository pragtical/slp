using System.ComponentModel;

/// <summary>Indicates that the parent property is notified when the value of the property that this attribute is applied to is modified. This class cannot be inherited.</summary>
public class NotifyParentPropertyAttribute : Attribute {

  /// <summary>Indicates the default attribute state, that the property should not notify the parent property of changes to its value. This field is read-only.</summary>
  public static NotifyParentPropertyAttribute Default;

  /// <summary>Indicates that the parent property is not be notified of changes to the value of the property. This field is read-only.</summary>
  public static NotifyParentPropertyAttribute No;

  /// <summary>Indicates that the parent property is notified of changes to the value of the property. This field is read-only.</summary>
  public static NotifyParentPropertyAttribute Yes;

  /// <summary>Gets or sets a value indicating whether the parent property should be notified of changes to the value of the property.</summary>
  /// <returns>`true` if the parent property should be notified of changes; otherwise, `false`.</returns>
  public bool NotifyParent { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.NotifyParentPropertyAttribute` class, using the specified value to determine whether the parent property is notified of changes to the value of the property.</summary>
  /// <param name="notifyParent">`true` if the parent should be notified of changes; otherwise, `false`.</param>
  public NotifyParentPropertyAttribute(bool notifyParent);

  /// <summary>Gets a value indicating whether the specified object is the same as the current object.</summary>
  /// <param name="obj">The object to test for equality.</param>
  /// <returns>`true` if the object is the same as this object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Gets the hash code for this object.</summary>
  /// <returns>The hash code for the object the attribute belongs to.</returns>
  public int GetHashCode();

  /// <summary>Gets a value indicating whether the current value of the attribute is the default value for the attribute.</summary>
  /// <returns>`true` if the current value of the attribute is the default value of the attribute; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
