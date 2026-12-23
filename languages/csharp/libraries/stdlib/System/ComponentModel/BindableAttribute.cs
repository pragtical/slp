using System.ComponentModel;

/// <summary>Specifies whether a member is typically used for binding. This class cannot be inherited.</summary>
public class BindableAttribute : Attribute {

  /// <summary>Specifies the default value for the `System.ComponentModel.BindableAttribute`, which is `System.ComponentModel.BindableAttribute.No`. This field is read-only.</summary>
  public static BindableAttribute Default;

  /// <summary>Specifies that a property is not typically used for binding. This field is read-only.</summary>
  public static BindableAttribute No;

  /// <summary>Specifies that a property is typically used for binding. This field is read-only.</summary>
  public static BindableAttribute Yes;

  /// <summary>Gets a value indicating that a property is typically used for binding.</summary>
  /// <returns>`true` if the property is typically used for binding; otherwise, `false`.</returns>
  public bool Bindable { get; }

  /// <summary>Gets a value indicating the direction or directions of this property's data binding.</summary>
  /// <returns>The direction of this property's data binding.</returns>
  public BindingDirection Direction { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.BindableAttribute` class with a Boolean value.</summary>
  /// <param name="bindable">`true` to use property for binding; otherwise, `false`.</param>
  public BindableAttribute(bool bindable);

  /// <summary>Initializes a new instance of the `System.ComponentModel.BindableAttribute` class.</summary>
  /// <param name="bindable">`true` to use property for binding; otherwise, `false`.</param>
  /// <param name="direction">One of the `System.ComponentModel.BindingDirection` values.</param>
  public BindableAttribute(bool bindable, BindingDirection direction);

  /// <summary>Initializes a new instance of the `System.ComponentModel.BindableAttribute` class with one of the `System.ComponentModel.BindableSupport` values.</summary>
  /// <param name="flags">One of the `System.ComponentModel.BindableSupport` values.</param>
  public BindableAttribute(BindableSupport flags);

  /// <summary>Initializes a new instance of the `System.ComponentModel.BindableAttribute` class.</summary>
  /// <param name="flags">One of the `System.ComponentModel.BindableSupport` values.</param>
  /// <param name="direction">One of the `System.ComponentModel.BindingDirection` values.</param>
  public BindableAttribute(BindableSupport flags, BindingDirection direction);

  /// <summary>Determines whether two `System.ComponentModel.BindableAttribute` objects are equal.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if the specified `System.ComponentModel.BindableAttribute` is equal to the current `System.ComponentModel.BindableAttribute`; `false` if it is not equal.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for the `System.ComponentModel.BindableAttribute` class.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.BindableAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Determines if this attribute is the default.</summary>
  /// <returns>`true` if the attribute is the default value for this attribute class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
