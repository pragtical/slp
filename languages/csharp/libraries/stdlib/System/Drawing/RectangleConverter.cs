using System.Drawing;

/// <summary>Converts rectangles from one data type to another. Access this class through the `System.ComponentModel.TypeDescriptor`.</summary>
public class RectangleConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.Drawing.RectangleConverter` class.</summary>
  public RectangleConverter();

  /// <summary>Determines if this converter can convert an object in the given source type to the native type of the converter.</summary>
  /// <param name="context">A formatter context. This object can be used to get additional information about the environment this converter is being called from. This may be `null`, so you should always check. Also, properties on the context object may also return `null`.</param>
  /// <param name="sourceType">The type you want to convert from.</param>
  /// <returns>This method returns `true` if this object can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Gets a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` object that provides a format context. This can be `null`, so you should always check. Also, properties on the context object can also return `null`.</param>
  /// <param name="destinationType">A `System.Type` object that represents the type you want to convert to.</param>
  /// <returns>This method returns `true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the given object to a `System.Drawing.Rectangle` object.</summary>
  /// <param name="context">A `System.ComponentModel.ITypeDescriptorContext` that can be used to get additional information about the environment this converter is being called from. This may be `null`, so you should always check. Also, properties on the context object may also return `null`.</param>
  /// <param name="culture">An `System.Globalization.CultureInfo` that contains culture specific information, such as the language, calendar, and cultural conventions associated with a specific culture. It is based on the RFC 1766 standard.</param>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be completed.</exception>
  /// <returns>The converted object.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the specified object to the specified type.</summary>
  /// <param name="context">A `System.ComponentModel.ITypeDescriptorContext` that can be used to get additional information about the environment this converter is being called from. This may be `null`, so you should always check. Also, properties on the context object may also return `null`.</param>
  /// <param name="culture">An `System.Globalization.CultureInfo` that contains culture specific information, such as the language, calendar, and cultural conventions associated with a specific culture. It is based on the RFC 1766 standard.</param>
  /// <param name="value">The object to convert.</param>
  /// <param name="destinationType">The type to convert the object to.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be completed.</exception>
  /// <returns>The converted object.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Creates an instance of this type given a set of property values for the object. This is useful for objects that are immutable but still want to provide changeable properties.</summary>
  /// <param name="context">A `System.ComponentModel.ITypeDescriptorContext` through which additional context can be provided.</param>
  /// <param name="propertyValues">A dictionary of new property values. The dictionary contains a series of name-value pairs, one for each property returned from a call to the `System.Drawing.RectangleConverter.GetProperties(System.ComponentModel.ITypeDescriptorContext,System.Object,System.Attribute[])` method.</param>
  /// <returns>The newly created object, or `null` if the object could not be created. The default implementation returns `null`.</returns>
  public object CreateInstance(ITypeDescriptorContext context, IDictionary propertyValues);

  /// <summary>Determines if changing a value on this object should require a call to `System.Drawing.RectangleConverter.CreateInstance(System.ComponentModel.ITypeDescriptorContext,System.Collections.IDictionary)` to create a new value.</summary>
  /// <param name="context">A type descriptor through which additional context can be provided.</param>
  /// <returns>This method returns `true` if `System.Drawing.RectangleConverter.CreateInstance(System.ComponentModel.ITypeDescriptorContext,System.Collections.IDictionary)` should be called when a change is made to one or more properties of this object; otherwise, `false`.</returns>
  public bool GetCreateInstanceSupported(ITypeDescriptorContext context);

  /// <summary>Retrieves the set of properties for this type. By default, a type does not return any properties.</summary>
  /// <param name="context">A `System.ComponentModel.ITypeDescriptorContext` through which additional context can be provided.</param>
  /// <param name="value">The value of the object to get the properties for.</param>
  /// <param name="attributes">An array of `System.Attribute` objects that describe the properties.</param>
  /// <returns>The set of properties that should be exposed for this data type. If no properties should be exposed, this may return `null`. The default implementation always returns `null`.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);

  /// <summary>Determines if this object supports properties. By default, this is `false`.</summary>
  /// <param name="context">A `System.ComponentModel.ITypeDescriptorContext` through which additional context can be provided.</param>
  /// <returns>This method returns `true` if `System.Drawing.RectangleConverter.GetProperties(System.ComponentModel.ITypeDescriptorContext,System.Object,System.Attribute[])` should be called to find the properties of this object; otherwise, `false`.</returns>
  public bool GetPropertiesSupported(ITypeDescriptorContext context);
}
