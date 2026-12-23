using System.ComponentModel;

/// <summary>Specifies that a list can be used as a data source. A visual designer should use this attribute to determine whether to display a particular list in a data-binding picker. This class cannot be inherited.</summary>
public class ListBindableAttribute : Attribute {

  /// <summary>Represents the default value for `System.ComponentModel.ListBindableAttribute`.</summary>
  public static ListBindableAttribute Default;

  /// <summary>Specifies that the list is not bindable. This `static` field is read-only.</summary>
  public static ListBindableAttribute No;

  /// <summary>Specifies that the list is bindable. This `static` field is read-only.</summary>
  public static ListBindableAttribute Yes;

  /// <summary>Gets whether the list is bindable.</summary>
  /// <returns>`true` if the list is bindable; otherwise, `false`.</returns>
  public bool ListBindable { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ListBindableAttribute` class using a value to indicate whether the list is bindable.</summary>
  /// <param name="listBindable">`true` if the list is bindable; otherwise, `false`.</param>
  public ListBindableAttribute(bool listBindable);

  /// <summary>Initializes a new instance of the `System.ComponentModel.ListBindableAttribute` class using `System.ComponentModel.BindableSupport` to indicate whether the list is bindable.</summary>
  /// <param name="flags">A `System.ComponentModel.BindableSupport` that indicates whether the list is bindable.</param>
  public ListBindableAttribute(BindableSupport flags);

  /// <summary>Returns whether the object passed is equal to this `System.ComponentModel.ListBindableAttribute`.</summary>
  /// <param name="obj">The object to test equality with.</param>
  /// <returns>`true` if the object passed is equal to this `System.ComponentModel.ListBindableAttribute`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.ListBindableAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Returns whether `System.ComponentModel.ListBindableAttribute.ListBindable` is set to the default value.</summary>
  /// <returns>`true` if `System.ComponentModel.ListBindableAttribute.ListBindable` is set to the default value; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
