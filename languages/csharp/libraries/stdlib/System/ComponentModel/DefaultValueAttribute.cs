using System.ComponentModel;

/// <summary>Specifies the default value for a property.</summary>
public class DefaultValueAttribute : Attribute {

  /// <summary>Gets the default value of the property this attribute is bound to.</summary>
  /// <returns>An `System.Object` that represents the default value of the property this attribute is bound to.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a `System.Boolean` value.</summary>
  /// <param name="value">A `System.Boolean` that is the default value.</param>
  public DefaultValueAttribute(bool value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using an 8-bit unsigned integer.</summary>
  /// <param name="value">An 8-bit unsigned integer that is the default value.</param>
  public DefaultValueAttribute(byte value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a Unicode character.</summary>
  /// <param name="value">A Unicode character that is the default value.</param>
  public DefaultValueAttribute(char value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a double-precision floating point number.</summary>
  /// <param name="value">A double-precision floating point number that is the default value.</param>
  public DefaultValueAttribute(double value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a 16-bit signed integer.</summary>
  /// <param name="value">A 16-bit signed integer that is the default value.</param>
  public DefaultValueAttribute(short value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a 32-bit signed integer.</summary>
  /// <param name="value">A 32-bit signed integer that is the default value.</param>
  public DefaultValueAttribute(int value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a 64-bit signed integer.</summary>
  /// <param name="value">A 64-bit signed integer that is the default value.</param>
  public DefaultValueAttribute(long value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class.</summary>
  /// <param name="value">An `System.Object` that represents the default value.</param>
  public DefaultValueAttribute(object value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a `System.SByte` value.</summary>
  /// <param name="value">The default signed byte value.</param>
  public DefaultValueAttribute(sbyte value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a single-precision floating point number.</summary>
  /// <param name="value">A single-precision floating point number that is the default value.</param>
  public DefaultValueAttribute(float value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a `System.String`.</summary>
  /// <param name="value">A `System.String` that is the default value.</param>
  public DefaultValueAttribute(string value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class, converting the specified value to the specified type, and using an invariant culture as the translation context.</summary>
  /// <param name="type">A `System.Type` that represents the type to convert the value to.</param>
  /// <param name="value">A `System.String` that can be converted to the type using the `System.ComponentModel.TypeConverter` for the type and the U.S. English culture.</param>
  public DefaultValueAttribute(Type type, string value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a `System.UInt16` value.</summary>
  /// <param name="value">The default unsigned 16-bit integer value.</param>
  public DefaultValueAttribute(ushort value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a `System.UInt32` value.</summary>
  /// <param name="value">The default unsigned integer value.</param>
  public DefaultValueAttribute(uint value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultValueAttribute` class using a `System.UInt64` value.</summary>
  /// <param name="value">The default unsigned long integer value.</param>
  public DefaultValueAttribute(ulong value);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.DefaultValueAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
