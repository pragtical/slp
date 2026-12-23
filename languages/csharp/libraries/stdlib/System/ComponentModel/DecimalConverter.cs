using System.ComponentModel;

/// <summary>Provides a type converter to convert `System.Decimal` objects to and from various other representations.</summary>
public class DecimalConverter : BaseNumberConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.DecimalConverter` class.</summary>
  public DecimalConverter();

  /// <summary>Gets a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="destinationType">A `System.Type` that represents the type you wish to convert to.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the given value object to a `System.Decimal` using the arguments.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">An optional `System.Globalization.CultureInfo`. If not supplied, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the value to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `destinationType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);
}
