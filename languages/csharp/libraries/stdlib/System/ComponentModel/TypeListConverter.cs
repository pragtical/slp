using System.ComponentModel;

/// <summary>Provides a type converter that can be used to populate a list box with available types.</summary>
public class TypeListConverter : TypeConverter {

  /// <summary>Gets a value indicating whether this converter can convert the specified `System.Type` of the source object using the given context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">The `System.Type` of the source object.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Gets a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="destinationType">A `System.Type` that represents the type you wish to convert to.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the specified object to the native type of the converter.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that specifies the culture used to represent the font.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the given value object to the specified destination type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">An optional `System.Globalization.CultureInfo`. If not supplied, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the value to.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted `value`.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Gets a collection of standard values for the data type this validator is designed for.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>A `System.ComponentModel.TypeConverter.StandardValuesCollection` that holds a standard set of valid values, or `null` if the data type does not support a standard set of values.</returns>
  public StandardValuesCollection GetStandardValues(ITypeDescriptorContext context);

  /// <summary>Gets a value indicating whether the list of standard values returned from the `System.ComponentModel.TypeListConverter.GetStandardValues(System.ComponentModel.ITypeDescriptorContext)` method is an exclusive list.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` because the `System.ComponentModel.TypeConverter.StandardValuesCollection` returned from `System.ComponentModel.TypeListConverter.GetStandardValues(System.ComponentModel.ITypeDescriptorContext)` is an exhaustive list of possible values. This method never returns `false`.</returns>
  public bool GetStandardValuesExclusive(ITypeDescriptorContext context);

  /// <summary>Gets a value indicating whether this object supports a standard set of values that can be picked from a list using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` because `System.ComponentModel.TypeListConverter.GetStandardValues(System.ComponentModel.ITypeDescriptorContext)` should be called to find a common set of values the object supports. This method never returns `false`.</returns>
  public bool GetStandardValuesSupported(ITypeDescriptorContext context);
}
