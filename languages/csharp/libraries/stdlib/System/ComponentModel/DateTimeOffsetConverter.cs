using System.ComponentModel;

/// <summary>Provides a type converter to convert `System.DateTimeOffset` structures to and from various other representations.</summary>
public class DateTimeOffsetConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.DateTimeOffsetConverter` class.</summary>
  public DateTimeOffsetConverter();

  /// <summary>Returns a value that indicates whether an object of the specified source type can be converted to a `System.DateTimeOffset`.</summary>
  /// <param name="context">The date format context.</param>
  /// <param name="sourceType">The source type to check.</param>
  /// <returns>`true` if the specified type can be converted to a `System.DateTimeOffset`; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Returns a value that indicates whether a `System.DateTimeOffset` can be converted to an object of the specified type.</summary>
  /// <param name="context">The date format context.</param>
  /// <param name="destinationType">The destination type to check.</param>
  /// <returns>`true` if a `System.DateTimeOffset` can be converted to the specified type; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the specified object to a `System.DateTimeOffset`.</summary>
  /// <param name="context">The date format context.</param>
  /// <param name="culture">The date culture.</param>
  /// <param name="value">The object to be converted.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>A `System.DateTimeOffset` that represents the specified object.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts a `System.DateTimeOffset` to an object of the specified type.</summary>
  /// <param name="context">The date format context.</param>
  /// <param name="culture">The date culture.</param>
  /// <param name="value">The `System.DateTimeOffset` to be converted.</param>
  /// <param name="destinationType">The type to convert to.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An object of the specified type that represents the `System.DateTimeOffset`.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);
}
