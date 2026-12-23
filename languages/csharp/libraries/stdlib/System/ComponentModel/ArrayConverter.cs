using System.ComponentModel;

/// <summary>Provides a type converter to convert `System.Array` objects to and from various other representations.</summary>
public class ArrayConverter : CollectionConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.ArrayConverter` class.</summary>
  public ArrayConverter();

  /// <summary>Converts the given value object to the specified destination type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">The culture into which `value` will be converted.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the value to.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Gets a collection of properties for the type of array specified by the value parameter.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">An `System.Object` that specifies the type of array to get the properties for.</param>
  /// <param name="attributes">An array of type `System.Attribute` that will be used as a filter.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that are exposed for an array, or `null` if there are no properties.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);

  /// <summary>Gets a value indicating whether this object supports properties.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` because `System.ComponentModel.ArrayConverter.GetProperties(System.ComponentModel.ITypeDescriptorContext,System.Object,System.Attribute[])` should be called to find the properties of this object. This method never returns `false`.</returns>
  public bool GetPropertiesSupported(ITypeDescriptorContext context);
}
