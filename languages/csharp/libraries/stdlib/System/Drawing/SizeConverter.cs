using System.Drawing;

/// <summary>The `System.Drawing.SizeConverter` class is used to convert from one data type to another. Access this class through the `System.ComponentModel.TypeDescriptor` object.</summary>
public class SizeConverter : TypeConverter {

  /// <summary>Initializes a new `System.Drawing.SizeConverter` object.</summary>
  public SizeConverter();

  /// <summary>Determines whether this converter can convert an object in the specified source type to the native type of the converter.</summary>
  /// <param name="context">A `System.ComponentModel.ITypeDescriptorContext` that can be used to get additional information about the environment this converter is being called from. This may be `null`, so you should always check. Also, properties on the context object may also return `null`.</param>
  /// <param name="sourceType">The type you want to convert from.</param>
  /// <returns>This method returns `true` if this object can perform the conversion.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Gets a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">A `System.ComponentModel.ITypeDescriptorContext` that can be used to get additional information about the environment this converter is being called from. This can be `null`, so always check. Also, properties on the context object can return `null`.</param>
  /// <param name="destinationType">A `System.Type` that represents the type you want to convert to.</param>
  /// <returns>This method returns `true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the specified object to the converter's native type.</summary>
  /// <param name="context">A `System.ComponentModel.ITypeDescriptorContext` that can be used to get additional information about the environment this converter is being called from. This may be `null`, so you should always check. Also, properties on the context object may also return `null`.</param>
  /// <param name="culture">An `System.Globalization.CultureInfo` object that contains culture specific information, such as the language, calendar, and cultural conventions associated with a specific culture. It is based on the RFC 1766 standard.</param>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be completed.</exception>
  /// <returns>The converted object.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the specified object to the specified type.</summary>
  /// <param name="context">A `System.ComponentModel.ITypeDescriptorContext` that can be used to get additional information about the environment this converter is being called from. This may be `null`, so you should always check. Also, properties on the context object may also return `null`.</param>
  /// <param name="culture">An `System.Globalization.CultureInfo` object that contains culture specific information, such as the language, calendar, and cultural conventions associated with a specific culture. It is based on the RFC 1766 standard.</param>
  /// <param name="value">The object to convert.</param>
  /// <param name="destinationType">The type to convert the object to.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be completed.</exception>
  /// <returns>The converted object.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Creates an object of this type by using a specified set of property values for the object. This is useful for creating non-changeable objects that have changeable properties.</summary>
  /// <param name="context">A `System.ComponentModel.TypeDescriptor` through which additional context can be provided.</param>
  /// <param name="propertyValues">A dictionary of new property values. The dictionary contains a series of name-value pairs, one for each property returned from the `System.Drawing.SizeConverter.GetProperties(System.ComponentModel.ITypeDescriptorContext,System.Object,System.Attribute[])` method.</param>
  /// <returns>The newly created object, or `null` if the object could not be created. The default implementation returns `null`.</returns>
  public object CreateInstance(ITypeDescriptorContext context, IDictionary propertyValues);

  /// <summary>Determines whether changing a value on this object should require a call to the `System.Drawing.SizeConverter.CreateInstance(System.ComponentModel.ITypeDescriptorContext,System.Collections.IDictionary)` method to create a new value.</summary>
  /// <param name="context">A `System.ComponentModel.TypeDescriptor` through which additional context can be provided.</param>
  /// <returns>`true` if the `System.Drawing.SizeConverter.CreateInstance(System.ComponentModel.ITypeDescriptorContext,System.Collections.IDictionary)` object should be called when a change is made to one or more properties of this object.</returns>
  public bool GetCreateInstanceSupported(ITypeDescriptorContext context);

  /// <summary>Retrieves the set of properties for this type. By default, a type does not have any properties to return.</summary>
  /// <param name="context">A `System.ComponentModel.TypeDescriptor` through which additional context can be provided.</param>
  /// <param name="value">The value of the object to get the properties for.</param>
  /// <param name="attributes">An array of `System.Attribute` objects that describe the properties.</param>
  /// <returns>The set of properties that should be exposed for this data type. If no properties should be exposed, this may return `null`. The default implementation always returns `null`.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);

  /// <summary>Determines whether this object supports properties. By default, this is `false`.</summary>
  /// <param name="context">A `System.ComponentModel.TypeDescriptor` through which additional context can be provided.</param>
  /// <returns>`true` if the `System.Drawing.SizeConverter.GetProperties(System.ComponentModel.ITypeDescriptorContext,System.Object,System.Attribute[])` method should be called to find the properties of this object.</returns>
  public bool GetPropertiesSupported(ITypeDescriptorContext context);
}
