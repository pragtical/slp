using System.ComponentModel;

/// <summary>Specifies the default binding property for a component. This class cannot be inherited.</summary>
public class DefaultBindingPropertyAttribute : Attribute {

  /// <summary>Represents the default value for the `System.ComponentModel.DefaultBindingPropertyAttribute` class.</summary>
  public static DefaultBindingPropertyAttribute Default;

  /// <summary>Gets the name of the default binding property for the component to which the `System.ComponentModel.DefaultBindingPropertyAttribute` is bound.</summary>
  /// <returns>The name of the default binding property for the component to which the `System.ComponentModel.DefaultBindingPropertyAttribute` is bound.</returns>
  public string Name { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultBindingPropertyAttribute` class using no parameters.</summary>
  public DefaultBindingPropertyAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultBindingPropertyAttribute` class using the specified property name.</summary>
  /// <param name="name">The name of the default binding property.</param>
  public DefaultBindingPropertyAttribute(string name);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.ComponentModel.DefaultBindingPropertyAttribute` instance.</summary>
  /// <param name="obj">The `System.Object` to compare with the current `System.ComponentModel.DefaultBindingPropertyAttribute` instance.</param>
  /// <returns>`true` if the object is equal to the current instance; otherwise, `false`, indicating they are not equal.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
