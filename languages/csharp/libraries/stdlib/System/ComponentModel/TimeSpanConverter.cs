using System.ComponentModel;

/// <summary>Provides a type converter to convert `System.TimeSpan` objects to and from other representations.</summary>
public class TimeSpanConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.TimeSpanConverter` class.</summary>
  public TimeSpanConverter();

  /// <summary>Gets a value indicating whether this converter can convert an object in the given source type to a `System.TimeSpan` using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">A `System.Type` that represents the type you wish to convert from.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Gets a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="destinationType">A `System.Type` that represents the type you wish to convert to.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationType` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`destinationType` is not a valid value for the target type.</exception>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the given object to a `System.TimeSpan`.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">An optional `System.Globalization.CultureInfo`. If not supplied, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <exception cref="T:System.FormatException">`value` is not a valid value for the target type.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the given object to another type.</summary>
  /// <param name="context">A formatter context.</param>
  /// <param name="culture">The culture into which `value` will be converted.</param>
  /// <param name="value">The object to convert.</param>
  /// <param name="destinationType">The type to convert the object to.</param>
  /// <returns>The converted object.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);
}
