using System.Security.Authentication.ExtendedProtection;

/// <summary>The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicyTypeConverter` class represents the type converter for extended protection policy used by the server to validate incoming client connections.</summary>
public class ExtendedProtectionPolicyTypeConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicyTypeConverter` class.</summary>
  public ExtendedProtectionPolicyTypeConverter();

  /// <summary>Returns whether this converter can convert the object to the specified type.</summary>
  /// <param name="context">The object to convert.</param>
  /// <param name="destinationType">A `System.Type` that represents the type you want to convert to.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Convert the object to the specified type.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` object. If `null` is passed, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert. This should be a `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` object.</param>
  /// <param name="destinationType">The `System.Type` to convert the value parameter to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `destinationType` parameter is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion could not be performed.</exception>
  /// <returns>An `System.Object` that represents the converted `value` parameter.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);
}
