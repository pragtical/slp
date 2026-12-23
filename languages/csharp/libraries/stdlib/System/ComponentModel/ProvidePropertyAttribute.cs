using System.ComponentModel;

/// <summary>Specifies the name of the property that an implementer of `System.ComponentModel.IExtenderProvider` offers to other components. This class cannot be inherited.</summary>
public class ProvidePropertyAttribute : Attribute {

  /// <summary>Gets the name of a property that this class provides.</summary>
  /// <returns>The name of a property that this class provides.</returns>
  public string PropertyName { get; }

  /// <summary>Gets the name of the data type this property can extend.</summary>
  /// <returns>The name of the data type this property can extend.</returns>
  public string ReceiverTypeName { get; }

  /// <summary>Gets a unique identifier for this attribute.</summary>
  /// <returns>An `System.Object` that is a unique identifier for the attribute.</returns>
  public object TypeId { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ProvidePropertyAttribute` class with the name of the property and the type of its receiver.</summary>
  /// <param name="propertyName">The name of the property extending to an object of the specified type.</param>
  /// <param name="receiverTypeName">The name of the data type this property can extend.</param>
  public ProvidePropertyAttribute(string propertyName, string receiverTypeName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.ProvidePropertyAttribute` class with the name of the property and its `System.Type`.</summary>
  /// <param name="propertyName">The name of the property extending to an object of the specified type.</param>
  /// <param name="receiverType">The `System.Type` of the data type of the object that can receive the property.</param>
  public ProvidePropertyAttribute(string propertyName, Type receiverType);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.ProvidePropertyAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.ProvidePropertyAttribute`.</returns>
  public int GetHashCode();
}
