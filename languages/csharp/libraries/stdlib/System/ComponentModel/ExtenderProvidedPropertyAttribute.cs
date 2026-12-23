using System.ComponentModel;

/// <summary>Specifies a property that is offered by an extender provider. This class cannot be inherited.</summary>
public class ExtenderProvidedPropertyAttribute : Attribute {

  /// <summary>Gets the property that is being provided.</summary>
  /// <returns>A `System.ComponentModel.PropertyDescriptor` encapsulating the property that is being provided.</returns>
  public PropertyDescriptor ExtenderProperty { get; }

  /// <summary>Gets the extender provider that is providing the property.</summary>
  /// <returns>The `System.ComponentModel.IExtenderProvider` that is providing the property.</returns>
  public IExtenderProvider Provider { get; }

  /// <summary>Gets the type of object that can receive the property.</summary>
  /// <returns>A `System.Type` describing the type of object that can receive the property.</returns>
  public Type ReceiverType { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ExtenderProvidedPropertyAttribute` class.</summary>
  public ExtenderProvidedPropertyAttribute();

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An `System.Object` to compare with this instance or a null reference (`Nothing` in Visual Basic).</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Provides an indication whether the value of this instance is the default value for the derived class.</summary>
  /// <returns>`true` if this instance is the default attribute for the class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
