using System.ComponentModel;

/// <summary>Provides a unified way of converting types of values to other types, as well as for accessing standard values and subproperties.</summary>
public class TypeConverter {

  /// <summary>Initializes a new instance of the `System.ComponentModel.TypeConverter` class.</summary>
  public TypeConverter();

  /// <summary>Returns whether this converter can convert an object of the given type to the type of this converter, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="sourceType">A `System.Type` that represents the type you want to convert from.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(ITypeDescriptorContext context, Type sourceType);

  /// <summary>Returns whether this converter can convert an object of the given type to the type of this converter.</summary>
  /// <param name="sourceType">A `System.Type` that represents the type you want to convert from.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertFrom(Type sourceType);

  /// <summary>Returns whether this converter can convert the object to the specified type, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="destinationType">A `System.Type` that represents the type you want to convert to.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(ITypeDescriptorContext context, Type destinationType);

  /// <summary>Returns whether this converter can convert the object to the specified type.</summary>
  /// <param name="destinationType">A `System.Type` that represents the type you want to convert to.</param>
  /// <returns>`true` if this converter can perform the conversion; otherwise, `false`.</returns>
  public bool CanConvertTo(Type destinationType);

  /// <summary>Converts the given object to the type of this converter, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">The `System.Globalization.CultureInfo` to use as the current culture.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the given value to the type of this converter.</summary>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertFrom(object value);

  /// <summary>Converts the given string to the type of this converter, using the invariant culture and the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="text">The `System.String` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted text.</returns>
  public object ConvertFromInvariantString(ITypeDescriptorContext context, string text);

  /// <summary>Converts the given string to the type of this converter, using the invariant culture.</summary>
  /// <param name="text">The `System.String` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted text.</returns>
  public object ConvertFromInvariantString(string text);

  /// <summary>Converts the given text to an object, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo`. If `null` is passed, the current culture is assumed.</param>
  /// <param name="text">The `System.String` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted text.</returns>
  public object ConvertFromString(ITypeDescriptorContext context, CultureInfo culture, string text);

  /// <summary>Converts the given text to an object, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="text">The `System.String` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted text.</returns>
  public object ConvertFromString(ITypeDescriptorContext context, string text);

  /// <summary>Converts the specified text to an object.</summary>
  /// <param name="text">The text representation of the object to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The string cannot be converted into the appropriate object.</exception>
  /// <returns>An `System.Object` that represents the converted text.</returns>
  public object ConvertFromString(string text);

  /// <summary>Converts the given value object to the specified type, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo`. If `null` is passed, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the `value` parameter to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `destinationType` parameter is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, object value, Type destinationType);

  /// <summary>Converts the given value object to the specified type, using the arguments.</summary>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <param name="destinationType">The `System.Type` to convert the `value` parameter to.</param>
  /// <exception cref="T:System.ArgumentNullException">The `destinationType` parameter is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public object ConvertTo(object value, Type destinationType);

  /// <summary>Converts the specified value to a culture-invariant string representation, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>A `System.String` that represents the converted value.</returns>
  public string ConvertToInvariantString(ITypeDescriptorContext context, object value);

  /// <summary>Converts the specified value to a culture-invariant string representation.</summary>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>A `System.String` that represents the converted value.</returns>
  public string ConvertToInvariantString(object value);

  /// <summary>Converts the given value to a string representation, using the specified context and culture information.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo`. If `null` is passed, the current culture is assumed.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public string ConvertToString(ITypeDescriptorContext context, CultureInfo culture, object value);

  /// <summary>Converts the given value to a string representation, using the given context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public string ConvertToString(ITypeDescriptorContext context, object value);

  /// <summary>Converts the specified value to a string representation.</summary>
  /// <param name="value">The `System.Object` to convert.</param>
  /// <exception cref="T:System.NotSupportedException">The conversion cannot be performed.</exception>
  /// <returns>An `System.Object` that represents the converted value.</returns>
  public string ConvertToString(object value);

  /// <summary>Re-creates an `System.Object` given a set of property values for the object.</summary>
  /// <param name="propertyValues">An `System.Collections.IDictionary` that represents a dictionary of new property values.</param>
  /// <returns>An `System.Object` representing the given `System.Collections.IDictionary`, or `null` if the object cannot be created. This method always returns `null`.</returns>
  public object CreateInstance(IDictionary propertyValues);

  /// <summary>Creates an instance of the type that this `System.ComponentModel.TypeConverter` is associated with, using the specified context, given a set of property values for the object.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="propertyValues">An `System.Collections.IDictionary` of new property values.</param>
  /// <returns>An `System.Object` representing the given `System.Collections.IDictionary`, or `null` if the object cannot be created. This method always returns `null`.</returns>
  public object CreateInstance(ITypeDescriptorContext context, IDictionary propertyValues);

  /// <summary>Returns whether changing a value on this object requires a call to the `System.ComponentModel.TypeConverter.CreateInstance(System.Collections.IDictionary)` method to create a new value.</summary>
  /// <returns>`true` if changing a property on this object requires a call to `System.ComponentModel.TypeConverter.CreateInstance(System.Collections.IDictionary)` to create a new value; otherwise, `false`.</returns>
  public bool GetCreateInstanceSupported();

  /// <summary>Returns whether changing a value on this object requires a call to `System.ComponentModel.TypeConverter.CreateInstance(System.Collections.IDictionary)` to create a new value, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if changing a property on this object requires a call to `System.ComponentModel.TypeConverter.CreateInstance(System.Collections.IDictionary)` to create a new value; otherwise, `false`.</returns>
  public bool GetCreateInstanceSupported(ITypeDescriptorContext context);

  /// <summary>Returns a collection of properties for the type of array specified by the value parameter, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">An `System.Object` that specifies the type of array for which to get properties.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that are exposed for this data type, or `null` if there are no properties.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value);

  /// <summary>Returns a collection of properties for the type of array specified by the value parameter, using the specified context and attributes.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">An `System.Object` that specifies the type of array for which to get properties.</param>
  /// <param name="attributes">An array of type `System.Attribute` that is used as a filter.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that are exposed for this data type, or `null` if there are no properties.</returns>
  public PropertyDescriptorCollection GetProperties(ITypeDescriptorContext context, object value, Attribute[] attributes);

  /// <summary>Returns a collection of properties for the type of array specified by the value parameter.</summary>
  /// <param name="value">An `System.Object` that specifies the type of array for which to get properties.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that are exposed for this data type, or `null` if there are no properties.</returns>
  public PropertyDescriptorCollection GetProperties(object value);

  /// <summary>Returns whether this object supports properties.</summary>
  /// <returns>`true` if `System.ComponentModel.TypeConverter.GetProperties(System.Object)` should be called to find the properties of this object; otherwise, `false`.</returns>
  public bool GetPropertiesSupported();

  /// <summary>Returns whether this object supports properties, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if `System.ComponentModel.TypeConverter.GetProperties(System.Object)` should be called to find the properties of this object; otherwise, `false`.</returns>
  public bool GetPropertiesSupported(ITypeDescriptorContext context);

  /// <summary>Returns a collection of standard values from the default context for the data type this type converter is designed for.</summary>
  /// <returns>A `System.ComponentModel.TypeConverter.StandardValuesCollection` containing a standard set of valid values, or `null` if the data type does not support a standard set of values.</returns>
  public ICollection GetStandardValues();

  /// <summary>Returns a collection of standard values for the data type this type converter is designed for when provided with a format context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context that can be used to extract additional information about the environment from which this converter is invoked. This parameter or properties of this parameter can be `null`.</param>
  /// <returns>A `System.ComponentModel.TypeConverter.StandardValuesCollection` that holds a standard set of valid values, or `null` if the data type does not support a standard set of values.</returns>
  public StandardValuesCollection GetStandardValues(ITypeDescriptorContext context);

  /// <summary>Returns whether the collection of standard values returned from `System.ComponentModel.TypeConverter.GetStandardValues` is an exclusive list.</summary>
  /// <returns>`true` if the `System.ComponentModel.TypeConverter.StandardValuesCollection` returned from `System.ComponentModel.TypeConverter.GetStandardValues` is an exhaustive list of possible values; `false` if other values are possible.</returns>
  public bool GetStandardValuesExclusive();

  /// <summary>Returns whether the collection of standard values returned from `System.ComponentModel.TypeConverter.GetStandardValues` is an exclusive list of possible values, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if the `System.ComponentModel.TypeConverter.StandardValuesCollection` returned from `System.ComponentModel.TypeConverter.GetStandardValues` is an exhaustive list of possible values; `false` if other values are possible.</returns>
  public bool GetStandardValuesExclusive(ITypeDescriptorContext context);

  /// <summary>Returns whether this object supports a standard set of values that can be picked from a list.</summary>
  /// <returns>`true` if `System.ComponentModel.TypeConverter.GetStandardValues` should be called to find a common set of values the object supports; otherwise, `false`.</returns>
  public bool GetStandardValuesSupported();

  /// <summary>Returns whether this object supports a standard set of values that can be picked from a list, using the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <returns>`true` if `System.ComponentModel.TypeConverter.GetStandardValues` should be called to find a common set of values the object supports; otherwise, `false`.</returns>
  public bool GetStandardValuesSupported(ITypeDescriptorContext context);

  /// <summary>Returns whether the given value object is valid for this type and for the specified context.</summary>
  /// <param name="context">An `System.ComponentModel.ITypeDescriptorContext` that provides a format context.</param>
  /// <param name="value">The `System.Object` to test for validity.</param>
  /// <returns>`true` if the specified value is valid for this object; otherwise, `false`.</returns>
  public bool IsValid(ITypeDescriptorContext context, object value);

  /// <summary>Returns whether the given value object is valid for this type.</summary>
  /// <param name="value">The object to test for validity.</param>
  /// <returns>`true` if the specified value is valid for this object; otherwise, `false`.</returns>
  public bool IsValid(object value);

  /// <summary>Represents a collection of values.</summary>
  public class StandardValuesCollection {

    /// <summary>Gets the number of objects in the collection.</summary>
    /// <returns>The number of objects in the collection.</returns>
    public int Count { get; }

    /// <summary>Gets the object at the specified index number.</summary>
    /// <param name="index">The zero-based index of the `System.Object` to get from the collection.</param>
    /// <returns>The `System.Object` with the specified index.</returns>
    public object Item { get; }

    /// <summary>Initializes a new instance of the `System.ComponentModel.TypeConverter.StandardValuesCollection` class.</summary>
    /// <param name="values">An `System.Collections.ICollection` that represents the objects to put into the collection.</param>
    public StandardValuesCollection(ICollection values);

    /// <summary>Copies the contents of this collection to an array.</summary>
    /// <param name="array">An `System.Array` that represents the array to copy to.</param>
    /// <param name="index">The index to start from.</param>
    public void CopyTo(Array array, int index);

    /// <summary>Returns an enumerator for this collection.</summary>
    /// <returns>An enumerator of type `System.Collections.IEnumerator`.</returns>
    public IEnumerator GetEnumerator();
  }
}
