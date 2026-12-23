using System.ComponentModel;

/// <summary>Provides a type converter to convert string objects to and from other representations.</summary>
public class StringConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.StringConverter` class.</summary>
  public StringConverter();

  /// <summary>Gets a value indicating whether this converter can convert an object in the given source type to a string using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">A `System.Type` that represents the type you wish to convert from.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Converts the specified value object to a `System.String` object.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">The `System.Globalization.CultureInfo` to use.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion could not be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);
}
