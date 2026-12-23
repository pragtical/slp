using System.ComponentModel;

/// <summary>Represents a class member, such as a property or event. This is an abstract base class.</summary>
public class MemberDescriptor {

  /// <summary>Gets the collection of attributes for this member.</summary>
  /// <returns>An `System.ComponentModel.AttributeCollection` that provides the attributes for this member, or an empty collection if there are no attributes in the `System.ComponentModel.MemberDescriptor.AttributeArray`.</returns>
  public AttributeCollection Attributes { get; }

  /// <summary>Gets the name of the category to which the member belongs, as specified in the `System.ComponentModel.CategoryAttribute`.</summary>
  /// <returns>The name of the category to which the member belongs. If there is no `System.ComponentModel.CategoryAttribute`, the category name is set to the default category, `Misc`.</returns>
  public string Category { get; }

  /// <summary>Gets the description of the member, as specified in the `System.ComponentModel.DescriptionAttribute`.</summary>
  /// <returns>The description of the member. If there is no `System.ComponentModel.DescriptionAttribute`, the property value is set to the default, which is an empty string ("").</returns>
  public string Description { get; }

  /// <summary>Gets whether this member should be set only at design time, as specified in the `System.ComponentModel.DesignOnlyAttribute`.</summary>
  /// <returns>`true` if this member should be set only at design time; `false` if the member can be set during run time.</returns>
  public bool DesignTimeOnly { get; }

  /// <summary>Gets the name that can be displayed in a window, such as a Properties window.</summary>
  /// <returns>The name to display for the member.</returns>
  public string DisplayName { get; }

  /// <summary>Gets a value indicating whether the member is browsable, as specified in the `System.ComponentModel.BrowsableAttribute`.</summary>
  /// <returns>`true` if the member is browsable; otherwise, `false`. If there is no `System.ComponentModel.BrowsableAttribute`, the property value is set to the default, which is `true`.</returns>
  public bool IsBrowsable { get; }

  /// <summary>Gets the name of the member.</summary>
  /// <returns>The name of the member.</returns>
  public string Name { get; }

  /// <summary>Compares this instance to the given object to see if they are equivalent.</summary>
  /// <param name="obj">The object to compare to the current instance.</param>
  /// <returns>`true` if equivalent; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.MemberDescriptor`.</returns>
  public int GetHashCode();
}
