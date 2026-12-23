using System.ComponentModel;

/// <summary>Provides a type converter to convert multiline strings to a simple string.</summary>
public class MultilineStringConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.MultilineStringConverter` class.</summary>
  public MultilineStringConverter();

  /// <summary>Converts the given value object to the specified type, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo`. If `null` is passed, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the value parameter to.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Returns a collection of properties for the type of array specified by the `value` parameter, using the specified context and attributes.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">An `System.Object` that specifies the type of array for which to get properties.</param>
  /// <param name="attributes">An array of type `System.Attribute` that is used as a filter.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that are exposed for this data type, or `null` if there are no properties.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);

  /// <summary>Returns whether this object supports properties, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if `erload:System.ComponentModel.MultilineStringConverter.GetProperties` should be called to find the properties of this object; otherwise, `false`.</returns>
  public bool GetPropertiesSupported(ITypeDescriptorContext context);
}
