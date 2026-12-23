using System.ComponentModel;

/// <summary>Provides a type converter to convert `System.DateOnly` objects to and from various other representations.</summary>
public class DateOnlyConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.DateOnlyConverter` class.</summary>
  public DateOnlyConverter();

  /// <summary>Gets a value indicating whether this converter can convert an object in the given source type to a `System.DateOnly` object using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">The type to convert from.</param>
  /// <returns>`true` if this object can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Gets a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="destinationType">The type to convert to.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the given value object to a `System.DateOnly` object.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">An optional `System.Globalization.CultureInfo`. If not supplied, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <returns>An `System.Object` that represents the converted `value`.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the given value object from a `System.DateOnly` object using the arguments.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">An optional `System.Globalization.CultureInfo`. If not supplied, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the value to.</param>
  /// <returns>An `System.Object` that represents the converted `value`.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);
}
