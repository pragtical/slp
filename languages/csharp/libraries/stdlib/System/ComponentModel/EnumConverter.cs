using System.ComponentModel;

/// <summary>Provides a type converter to convert `System.Enum` objects to and from various other representations.</summary>
public class EnumConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.EnumConverter` class for the given type.</summary>
  /// <param name="type">A `System.Type` that represents the type of enumeration to associate with this enumeration converter.</param>
  /// <exception cref="T:System.ArgumentException">.NET 9 and later versions: `type` is not of an enum type.</exception>
  public EnumConverter(Type type);

  /// <summary>Gets a value indicating whether this converter can convert an object in the given source type to an enumeration object using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">A `System.Type` that represents the type you wish to convert from.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Gets a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="destinationType">A `System.Type` that represents the type you wish to convert to.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the specified value object to an enumeration object.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">An optional `System.Globalization.CultureInfo`. If not supplied, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.FormatException">`value` is not a valid value for the target type.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted `value`.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the given value object to the specified destination type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">An optional `System.Globalization.CultureInfo`. If not supplied, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the value to.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is not a valid value for the enumeration.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted `value`.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Gets a collection of standard values for the data type this validator is designed for.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>A `System.ComponentModel.TypeConverter.StandardValuesCollection` that holds a standard set of valid values, or `null` if the data type does not support a standard set of values.</returns>
  public StandardValuesCollection GetStandardValues(ITypeDescriptorContext context);

  /// <summary>Gets a value indicating whether the list of standard values returned from `System.ComponentModel.TypeConverter.GetStandardValues` is an exclusive list using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if the `System.ComponentModel.TypeConverter.StandardValuesCollection` returned from `System.ComponentModel.TypeConverter.GetStandardValues` is an exhaustive list of possible values; `false` if other values are possible.</returns>
  public bool GetStandardValuesExclusive(ITypeDescriptorContext context);

  /// <summary>Gets a value indicating whether this object supports a standard set of values that can be picked from a list using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` because `System.ComponentModel.TypeConverter.GetStandardValues` should be called to find a common set of values the object supports. This method never returns `false`.</returns>
  public bool GetStandardValuesSupported(ITypeDescriptorContext context);

  /// <summary>Gets a value indicating whether the given object value is valid for this type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">The `System.Object` to test.</param>
  /// <returns>`true` if the specified value is valid for this object; otherwise, `false`.</returns>
  public bool IsValid(ITypeDescriptorContext context, object value);
}
