using System.ComponentModel;

/// <summary>Provides a type converter to convert `System.Version` objects to and from various other representations.</summary>
public class VersionConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.VersionConverter` class.</summary>
  public VersionConverter();

  /// <summary>Gets a value indicating whether this converter can convert an object in the given source type to a `System.Version`.</summary>
  /// <param name="context">An object that provides contextual information.</param>
  /// <param name="sourceType">The type of the object to be converted.</param>
  /// <returns>`true` if this converter can convert sourceType to a `System.Version`; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Gets a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">An object that provides contextual information.</param>
  /// <param name="destinationType">The target type for the conversion.</param>
  /// <returns>`true` if the converter can convert an object to the given destination type; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the specified object to a `System.Version`.</summary>
  /// <param name="context">An object that provides contextual information.</param>
  /// <param name="culture">The culture to use for the conversion.</param>
  /// <param name="value">The value to convert to a `System.Version`.</param>
  /// <exception cref="T:System.FormatException">`value` is not a valid `System.Version` string.</exception>
  /// <returns>`value` converted to a `System.Version` value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the specified value to the specified destination type using the specified context and arguments.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">The culture that supplies formatting information for the conversion.</param>
  /// <param name="value">The value to be converted.</param>
  /// <param name="destinationType">The type to convert the value parameter to.</param>
  /// <returns>An object that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Returns a value that indicates whether the given value object is valid for this type and for the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">The object to test for validity.</param>
  /// <returns>`true` if the specified value is valid for this object; otherwise, `false`.</returns>
  public bool IsValid(ITypeDescriptorContext context, object value);
}
