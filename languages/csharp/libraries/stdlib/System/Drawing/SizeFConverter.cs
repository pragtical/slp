using System.Drawing;

/// <summary>Converts `System.Drawing.SizeF` objects from one type to another.</summary>
public class SizeFConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.Drawing.SizeFConverter` class.</summary>
  public SizeFConverter();

  /// <summary>Returns a value indicating whether the converter can convert from the type specified to the `System.Drawing.SizeF` type, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` through which additional context can be supplied.</param>
  /// <param name="sourceType">A `System.Type` the represents the type you wish to convert from.</param>
  /// <returns>`true` to indicate the conversion can be performed; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Returns a value indicating whether the `System.Drawing.SizeFConverter` can convert a `System.Drawing.SizeF` to the specified type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` through which additional context can be supplied.</param>
  /// <param name="destinationType">A `System.Type` that represents the type you want to convert from.</param>
  /// <returns>`true` if this converter can perform the conversion otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the given object to the type of this converter, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">The `System.Globalization.CultureInfo` to use as the current culture.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the given value object to the specified type, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo`. If null is passed, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the value parameter to.</param>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Creates an instance of a `System.Drawing.SizeF` with the specified property values using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` through which additional context can be supplied.</param>
  /// <param name="propertyValues">An `System.Collections.IDictionary` containing property names and values.</param>
  /// <returns>An `System.Object` representing the new `System.Drawing.SizeF`, or `null` if the object cannot be created.</returns>
  public object CreateInstance(ITypeDescriptorContext context, IDictionary propertyValues);

  /// <summary>Returns a value indicating whether changing a value on this object requires a call to the `erload:System.Drawing.SizeFConverter.CreateInstance` method to create a new value.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context. This may be `null`.</param>
  /// <returns>Always returns `true`.</returns>
  public bool GetCreateInstanceSupported(ITypeDescriptorContext context);

  /// <summary>Retrieves a set of properties for the `System.Drawing.SizeF` type using the specified context and attributes.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` through which additional context can be supplied.</param>
  /// <param name="value">The `System.Object` to return properties for.</param>
  /// <param name="attributes">An array of `System.Attribute` objects that describe the properties.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` containing the properties.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);

  /// <summary>Returns whether the `System.Drawing.SizeF` type supports properties.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` through which additional context can be supplied.</param>
  /// <returns>Always returns `true`.</returns>
  public bool GetPropertiesSupported(ITypeDescriptorContext context);
}
