using System.ComponentModel;

/// <summary>Specifies the data source and data member properties for a component that supports complex data binding. This class cannot be inherited.</summary>
public class ComplexBindingPropertiesAttribute : Attribute {

  /// <summary>Represents the default value for the `System.ComponentModel.ComplexBindingPropertiesAttribute` class.</summary>
  public static ComplexBindingPropertiesAttribute Default;

  /// <summary>Gets the name of the data member property for the component to which the `System.ComponentModel.ComplexBindingPropertiesAttribute` is bound.</summary>
  /// <returns>The name of the data member property for the component to which `System.ComponentModel.ComplexBindingPropertiesAttribute` is bound.</returns>
  public string DataMember { get; }

  /// <summary>Gets the name of the data source property for the component to which the `System.ComponentModel.ComplexBindingPropertiesAttribute` is bound.</summary>
  /// <returns>The name of the data source property for the component to which `System.ComponentModel.ComplexBindingPropertiesAttribute` is bound.</returns>
  public string DataSource { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ComplexBindingPropertiesAttribute` class using no parameters.</summary>
  public ComplexBindingPropertiesAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.ComplexBindingPropertiesAttribute` class using the specified data source.</summary>
  /// <param name="dataSource">The name of the property to be used as the data source.</param>
  public ComplexBindingPropertiesAttribute(string dataSource);

  /// <summary>Initializes a new instance of the `System.ComponentModel.ComplexBindingPropertiesAttribute` class using the specified data source and data member.</summary>
  /// <param name="dataSource">The name of the property to be used as the data source.</param>
  /// <param name="dataMember">The name of the property to be used as the source for data.</param>
  public ComplexBindingPropertiesAttribute(string dataSource, string dataMember);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.ComponentModel.ComplexBindingPropertiesAttribute` instance.</summary>
  /// <param name="obj">The `System.Object` to compare with the current `System.ComponentModel.ComplexBindingPropertiesAttribute` instance.</param>
  /// <returns>`true` if the object is equal to the current instance; otherwise, `false`, indicating they are not equal.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
