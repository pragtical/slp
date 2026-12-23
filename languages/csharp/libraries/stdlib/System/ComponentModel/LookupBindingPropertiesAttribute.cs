using System.ComponentModel;

/// <summary>Specifies the properties that support lookup-based binding. This class cannot be inherited.</summary>
public class LookupBindingPropertiesAttribute : Attribute {

  /// <summary>Represents the default value for the `System.ComponentModel.LookupBindingPropertiesAttribute` class.</summary>
  public static LookupBindingPropertiesAttribute Default;

  /// <summary>Gets the name of the data source property for the component to which the `System.ComponentModel.LookupBindingPropertiesAttribute` is bound.</summary>
  /// <returns>The data source property for the component to which the `System.ComponentModel.LookupBindingPropertiesAttribute` is bound.</returns>
  public string DataSource { get; }

  /// <summary>Gets the name of the display member property for the component to which the `System.ComponentModel.LookupBindingPropertiesAttribute` is bound.</summary>
  /// <returns>The name of the display member property for the component to which the `System.ComponentModel.LookupBindingPropertiesAttribute` is bound.</returns>
  public string DisplayMember { get; }

  /// <summary>Gets the name of the lookup member for the component to which this attribute is bound.</summary>
  /// <returns>The name of the lookup member for the component to which the `System.ComponentModel.LookupBindingPropertiesAttribute` is bound.</returns>
  public string LookupMember { get; }

  /// <summary>Gets the name of the value member property for the component to which the `System.ComponentModel.LookupBindingPropertiesAttribute` is bound.</summary>
  /// <returns>The name of the value member property for the component to which the `System.ComponentModel.LookupBindingPropertiesAttribute` is bound.</returns>
  public string ValueMember { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.LookupBindingPropertiesAttribute` class using no parameters.</summary>
  public LookupBindingPropertiesAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.LookupBindingPropertiesAttribute` class.</summary>
  /// <param name="dataSource">The name of the property to be used as the data source.</param>
  /// <param name="displayMember">The name of the property to be used for the display name.</param>
  /// <param name="valueMember">The name of the property to be used as the source for values.</param>
  /// <param name="lookupMember">The name of the property to be used for lookups.</param>
  public LookupBindingPropertiesAttribute(string dataSource, string displayMember, string valueMember, string lookupMember);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.ComponentModel.LookupBindingPropertiesAttribute` instance.</summary>
  /// <param name="obj">The `System.Object` to compare with the current `System.ComponentModel.LookupBindingPropertiesAttribute` instance.</param>
  /// <returns>`true` if the object is equal to the current instance; otherwise, `false`, indicating they are not equal.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.LookupBindingPropertiesAttribute`.</returns>
  public int GetHashCode();
}
