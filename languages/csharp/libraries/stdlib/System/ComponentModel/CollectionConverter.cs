using System.ComponentModel;

/// <summary>Provides a type converter to convert collection objects to and from various other representations.</summary>
public class CollectionConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.CollectionConverter` class.</summary>
  public CollectionConverter();

  /// <summary>Converts the given value object to the specified destination type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">The culture to which `value` will be converted.</param>
  /// <param name="value">The `System.Object` to convert. This parameter must inherit from `System.Collections.ICollection`.</param>
  /// <param name="destinationType">The `System.Type` to convert the value to.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Gets a collection of properties for the type of array specified by the value parameter using the specified context and attributes.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">An `System.Object` that specifies the type of array to get the properties for.</param>
  /// <param name="attributes">An array of type `System.Attribute` that will be used as a filter.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that are exposed for this data type, or `null` if there are no properties. This method always returns `null`.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);
}
