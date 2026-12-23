using System.ComponentModel;

/// <summary>Provides a base type converter for nonfloating-point numerical types.</summary>
public class BaseNumberConverter : TypeConverter {

  /// <summary>Determines if this converter can convert an object in the given source type to the native type of the converter.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">A `System.Type` that represents the type from which you want to convert.</param>
  /// <returns>`true` if this converter can perform the operation; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Returns a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="destinationType">A `System.Type` that represents the type to which you want to convert.</param>
  /// <returns>`true` if this converter can perform the operation; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the given object to the converter's native type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that specifies the culture to represent the number.</param>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.Exception">`value` is not a valid value for the target type.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the specified object to another type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` that specifies the culture to represent the number.</param>
  /// <param name="value">The object to convert.</param>
  /// <param name="destinationType">The type to convert the object to.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);
}
