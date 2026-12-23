using System.ComponentModel;

/// <summary>Provides a type converter to convert expandable objects to and from various other representations.</summary>
public class ExpandableObjectConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.ExpandableObjectConverter` class.</summary>
  public ExpandableObjectConverter();

  /// <summary>Gets a collection of properties for the type of object specified by the value parameter.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">An `System.Object` that specifies the type of object to get the properties for.</param>
  /// <param name="attributes">An array of type `System.Attribute` that will be used as a filter.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that are exposed for the component, or `null` if there are no properties.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);

  /// <summary>Gets a value indicating whether this object supports properties using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` because `System.ComponentModel.TypeConverter.GetProperties(System.Object)` should be called to find the properties of this object. This method never returns `false`.</returns>
  public bool GetPropertiesSupported(ITypeDescriptorContext context);
}
