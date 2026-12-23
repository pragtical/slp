using System.Drawing;

/// <summary>Converts a `System.Drawing.Point` object from one data type to another.</summary>
public class PointConverter : TypeConverter {

  /// <summary>Initializes a new instance of the `System.Drawing.PointConverter` class.</summary>
  public PointConverter();

  /// <summary>Determines if this converter can convert an object in the given source type to the native type of the converter.</summary>
  /// <param name="context">A formatter context. This object can be used to get additional information about the environment this converter is being called from. This may be `null`, so you should always check. Also, properties on the context object may also return `null`.</param>
  /// <param name="sourceType">The type you want to convert from.</param>
  /// <returns>`true` if this object can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Gets a value indicating whether this converter can convert an object to the given destination type using the context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` object that provides a format context.</param>
  /// <param name="destinationType">A `System.Type` object that represents the type you want to convert to.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the specified object to a `System.Drawing.Point` object.</summary>
  /// <param name="context">A formatter context. This object can be used to get additional information about the environment this converter is being called from. This may be `null`, so you should always check. Also, properties on the context object may also return `null`.</param>
  /// <param name="culture">An object that contains culture specific information, such as the language, calendar, and cultural conventions associated with a specific culture. It is based on the RFC 1766 standard.</param>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be completed.</exception>
  /// <returns>The converted object.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the specified object to the specified type.</summary>
  /// <param name="context">A formatter context. This object can be used to get additional information about the environment this converter is being called from. This may be `null`, so you should always check. Also, properties on the context object may also return `null`.</param>
  /// <param name="culture">An object that contains culture specific information, such as the language, calendar, and cultural conventions associated with a specific culture. It is based on the RFC 1766 standard.</param>
  /// <param name="value">The object to convert.</param>
  /// <param name="destinationType">The type to convert the object to.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be completed.</exception>
  /// <returns>The converted object.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Creates an instance of this type given a set of property values for the object.</summary>
  /// <param name="context">A type descriptor through which additional context can be provided.</param>
  /// <param name="propertyValues">A dictionary of new property values. The dictionary contains a series of name-value pairs, one for each property returned from `System.Drawing.PointConverter.GetProperties(System.ComponentModel.ITypeDescriptorContext,System.Object,System.Attribute[])`.</param>
  /// <returns>The newly created object, or `null` if the object could not be created. The default implementation returns `null`.</returns>
  public object CreateInstance(ITypeDescriptorContext context, IDictionary propertyValues);

  /// <summary>Determines if changing a value on this object should require a call to `System.Drawing.PointConverter.CreateInstance(System.ComponentModel.ITypeDescriptorContext,System.Collections.IDictionary)` to create a new value.</summary>
  /// <param name="context">A `System.ComponentModel.TypeDescriptor` through which additional context can be provided.</param>
  /// <returns>`true` if the `System.Drawing.PointConverter.CreateInstance(System.ComponentModel.ITypeDescriptorContext,System.Collections.IDictionary)` method should be called when a change is made to one or more properties of this object; otherwise, `false`.</returns>
  public bool GetCreateInstanceSupported(ITypeDescriptorContext context);

  /// <summary>Retrieves the set of properties for this type. By default, a type does not return any properties.</summary>
  /// <param name="context">A type descriptor through which additional context can be provided.</param>
  /// <param name="value">The value of the object to get the properties for.</param>
  /// <param name="attributes">An array of `System.Attribute` objects that describe the properties.</param>
  /// <returns>The set of properties that are exposed for this data type. If no properties are exposed, this method might return `null`. The default implementation always returns `null`.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);

  /// <summary>Determines if this object supports properties. By default, this is `false`.</summary>
  /// <param name="context">A `System.ComponentModel.TypeDescriptor` through which additional context can be provided.</param>
  /// <returns>`true` if `System.Drawing.PointConverter.GetProperties(System.ComponentModel.ITypeDescriptorContext,System.Object,System.Attribute[])` should be called to find the properties of this object; otherwise, `false`.</returns>
  public bool GetPropertiesSupported(ITypeDescriptorContext context);
}
