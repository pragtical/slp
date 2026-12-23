using System.ComponentModel;

/// <summary>Indicates whether the component associated with this attribute has been inherited from a base class. This class cannot be inherited.</summary>
public class InheritanceAttribute : Attribute {

  /// <summary>Specifies that the default value for `System.ComponentModel.InheritanceAttribute` is `System.ComponentModel.InheritanceAttribute.NotInherited`. This field is read-only.</summary>
  public static InheritanceAttribute Default;

  /// <summary>Specifies that the component is inherited. This field is read-only.</summary>
  public static InheritanceAttribute Inherited;

  /// <summary>Specifies that the component is inherited and is read-only. This field is read-only.</summary>
  public static InheritanceAttribute InheritedReadOnly;

  /// <summary>Specifies that the component is not inherited. This field is read-only.</summary>
  public static InheritanceAttribute NotInherited;

  /// <summary>Gets or sets the current inheritance level stored in this attribute.</summary>
  /// <returns>The `System.ComponentModel.InheritanceLevel` stored in this attribute.</returns>
  public InheritanceLevel InheritanceLevel { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.InheritanceAttribute` class.</summary>
  public InheritanceAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.InheritanceAttribute` class with the specified inheritance level.</summary>
  /// <param name="inheritanceLevel">An `System.ComponentModel.InheritanceLevel` that indicates the level of inheritance to set this attribute to.</param>
  public InheritanceAttribute(InheritanceLevel inheritanceLevel);

  /// <summary>Override to test for equality.</summary>
  /// <param name="value">The object to test.</param>
  /// <returns>`true` if the object is the same; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hashcode for this object.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.InheritanceAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Gets a value indicating whether the current value of the attribute is the default value for the attribute.</summary>
  /// <returns>`true` if the current value of the attribute is the default; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();

  /// <summary>Converts this attribute to a string.</summary>
  /// <returns>A string that represents this `System.ComponentModel.InheritanceAttribute`.</returns>
  public string ToString();
}
