using System.ComponentModel;

/// <summary>Provides a type converter to convert `System.Boolean` objects to and from various other representations.</summary>
public class BooleanConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.BooleanConverter` class.</summary>
  public BooleanConverter();

  /// <summary>Gets a value indicating whether this converter can convert an object in the given source type to a Boolean object using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">A `System.Type` that represents the type you wish to convert from.</param>
  /// <returns>`true` if this object can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Converts the given value object to a Boolean object.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that specifies the culture to which to convert.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.FormatException">`value` is not a valid value for the target type.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted `value`.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Gets a collection of standard values for the Boolean data type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>A `System.ComponentModel.TypeConverter.StandardValuesCollection` that holds a standard set of valid values.</returns>
  public StandardValuesCollection GetStandardValues(ITypeDescriptorContext context);

  /// <summary>Gets a value indicating whether the list of standard values returned from the `System.ComponentModel.BooleanConverter.GetStandardValues(System.ComponentModel.ITypeDescriptorContext)` method is an exclusive list.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` because the `System.ComponentModel.TypeConverter.StandardValuesCollection` returned from `System.ComponentModel.BooleanConverter.GetStandardValues(System.ComponentModel.ITypeDescriptorContext)` is an exhaustive list of possible values. This method never returns `false`.</returns>
  public bool GetStandardValuesExclusive(ITypeDescriptorContext context);

  /// <summary>Gets a value indicating whether this object supports a standard set of values that can be picked from a list.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` because `System.ComponentModel.BooleanConverter.GetStandardValues(System.ComponentModel.ITypeDescriptorContext)` can be called to find a common set of values the object supports. This method never returns `false`.</returns>
  public bool GetStandardValuesSupported(ITypeDescriptorContext context);
}
