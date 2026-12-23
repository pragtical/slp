using System.ComponentModel;

/// <summary>Provides automatic conversion between a nullable type and its underlying primitive type.</summary>
public class NullableConverter : TypeConverter {

  /// <summary>Gets the nullable type.</summary>
  /// <returns>A `System.Type` that represents the nullable type.</returns>
  public Type NullableType { get; }

  /// <summary>Gets the underlying type.</summary>
  /// <returns>A `System.Type` that represents the underlying type.</returns>
  public Type UnderlyingType { get; }

  /// <summary>Gets the underlying type converter.</summary>
  /// <returns>A `System.ComponentModel.TypeConverter` that represents the underlying type converter.</returns>
  public TypeConverter UnderlyingTypeConverter { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.NullableConverter` class.</summary>
  /// <param name="type">The specified nullable type.</param>
  /// <exception cref="T:System.ArgumentException">`type` is not a nullable type.</exception>
  public NullableConverter(Type type);

  /// <summary>Returns whether this converter can convert an object of the given type to the type of this converter, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">A `System.Type` that represents the type you want to convert from.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Returns whether this converter can convert the object to the specified type, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="destinationType">A `System.Type` that represents the type you want to convert to.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Converts the given object to the type of this converter, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">The `System.Globalization.CultureInfo` to use as the current culture.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the given value object to the specified type, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">The `System.Globalization.CultureInfo` to use as the current culture.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the value parameter to.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Creates an instance of the type that this `System.ComponentModel.TypeConverter` is associated with, using the specified context, given a set of property values for the object.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="propertyValues">An `System.Collections.IDictionary` of new property values.</param>
  /// <returns>An `System.Object` representing the given `System.Collections.IDictionary`, or `null` if the object cannot be created. This method always returns `null`.</returns>
  public object CreateInstance(ITypeDescriptorContext context, IDictionary propertyValues);

  /// <summary>Returns whether changing a value on this object requires a call to `System.ComponentModel.TypeConverter.CreateInstance(System.Collections.IDictionary)` to create a new value, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if changing a property on this object requires a call to `System.ComponentModel.TypeConverter.CreateInstance(System.Collections.IDictionary)` to create a new value; otherwise, `false`.</returns>
  public bool GetCreateInstanceSupported(ITypeDescriptorContext context);

  /// <summary>Returns a collection of properties for the type of array specified by the value parameter, using the specified context and attributes.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">An `System.Object` that specifies the type of array for which to get properties.</param>
  /// <param name="attributes">An array of type `System.Attribute` that is used as a filter.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that are exposed for this data type, or `null` if there are no properties.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);

  /// <summary>Returns whether this object supports properties, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if `System.ComponentModel.TypeConverter.GetProperties(System.Object)` should be called to find the properties of this object; otherwise, `false`.</returns>
  public bool GetPropertiesSupported(ITypeDescriptorContext context);

  /// <summary>Returns a collection of standard values for the data type this type converter is designed for when provided with a format context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context that can be used to extract additional information about the environment from which this converter is invoked. This parameter or properties of this parameter can be `null`.</param>
  /// <returns>A `System.ComponentModel.TypeConverter.StandardValuesCollection` that holds a standard set of valid values, or `null` if the data type does not support a standard set of values.</returns>
  public StandardValuesCollection GetStandardValues(ITypeDescriptorContext context);

  /// <summary>Returns whether the collection of standard values returned from `erload:System.ComponentModel.TypeConverter.GetStandardValues` is an exclusive list of possible values, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if the `System.ComponentModel.TypeConverter.StandardValuesCollection` returned from `System.ComponentModel.TypeConverter.GetStandardValues` is an exhaustive list of possible values; `false` if other values are possible.</returns>
  public bool GetStandardValuesExclusive(ITypeDescriptorContext context);

  /// <summary>Returns whether this object supports a standard set of values that can be picked from a list, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if `System.ComponentModel.TypeConverter.GetStandardValues` should be called to find a common set of values the object supports; otherwise, `false`.</returns>
  public bool GetStandardValuesSupported(ITypeDescriptorContext context);

  /// <summary>Returns whether the given value object is valid for this type and for the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">The `System.Object` to test for validity.</param>
  /// <returns>`true` if the specified value is valid for this object; otherwise, `false`.</returns>
  public bool IsValid(ITypeDescriptorContext context, object value);
}
