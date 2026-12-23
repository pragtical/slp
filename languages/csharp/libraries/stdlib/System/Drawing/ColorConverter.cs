using System.Drawing;

/// <summary>Converts colors from one data type to another. Access this class through the `System.ComponentModel.TypeDescriptor`.</summary>
public class ColorConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.Drawing.ColorConverter` class.</summary>
  public ColorConverter();

  /// <summary>Determines if this converter can convert an object in the given source type to the native type of the converter.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context. You can use this object to get additional information about the environment from which this converter is being invoked.</param>
  /// <param name="sourceType">The type from which you want to convert.</param>
  /// <returns>`true` if this object can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Returns a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">A format context.</param>
  /// <param name="destinationType">The type to which you want to convert.</param>
  /// <returns>`true` if this converter can perform the operation; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the given object to the converter's native type.</summary>
  /// <param name="context">A `System.ComponentModel.TypeDescriptor` that provides a format context. You can use this object to get additional information about the environment from which this converter is being invoked.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that specifies the culture to represent the color.</param>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` representing the converted value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the specified object to another type.</summary>
  /// <param name="context">A formatter context. Use this object to extract additional information about the environment from which this converter is being invoked. Always check whether this value is `null`. Also, properties on the context object may return `null`.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that specifies the culture to represent the color.</param>
  /// <param name="value">The object to convert.</param>
  /// <param name="destinationType">The type to convert the object to.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` representing the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Retrieves a collection containing a set of standard values for the data type for which this validator is designed. This will return `null` if the data type does not support a standard set of values.</summary>
  /// <param name="context">A formatter context. Use this object to extract additional information about the environment from which this converter is being invoked. Always check whether this value is `null`. Also, properties on the context object may return `null`.</param>
  /// <returns>A collection containing `null` or a standard set of valid values. The default implementation always returns `null`.</returns>
  public StandardValuesCollection GetStandardValues(ITypeDescriptorContext context);

  /// <summary>Determines if this object supports a standard set of values that can be chosen from a list.</summary>
  /// <param name="context">A `System.ComponentModel.TypeDescriptor` through which additional context can be provided.</param>
  /// <returns>`true` if `erload:System.Drawing.ColorConverter.GetStandardValues` must be called to find a common set of values the object supports; otherwise, `false`.</returns>
  public bool GetStandardValuesSupported(ITypeDescriptorContext context);
}
