using System;

/// <summary>Converts a `System.String` type to a `System.Uri` type, and vice versa.</summary>
public class UriTypeConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.UriTypeConverter` class.</summary>
  public UriTypeConverter();

  /// <summary>Returns whether this converter can convert an object of the given type to the type of this converter.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">A `System.Type` that represents the type that you want to convert from.</param>
  /// <exception cref="T:System.ArgumentNullException">The `sourceType` parameter is `null`.</exception>
  /// <returns>`true` if `sourceType` is a `System.String` type or a `System.Uri` type can be assigned from `sourceType`; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Returns whether this converter can convert the object to the specified type, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="destinationType">A `System.Type` that represents the type that you want to convert to.</param>
  /// <returns>`true` if `destinationType` is of type `System.ComponentModel.Design.Serialization.InstanceDescriptor`, `System.String`, or `System.Uri`; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the given object to the type of this converter, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">The `System.Globalization.CultureInfo` to use as the current culture.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts a given value object to the specified type, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo`. If `null` is passed, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the `value` parameter to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `destinationType` parameter is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Returns whether the given value object is a `System.Uri` or a `System.Uri` can be created from it.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">The `System.Object` to test for validity.</param>
  /// <returns>`true` if `value` is a `System.Uri` or a `System.String` from which a `System.Uri` can be created; otherwise, `false`.</returns>
  public bool IsValid(ITypeDescriptorContext context, object value);
}
