using System.Runtime.Serialization;

/// <summary>Represents a base implementation of the `System.Runtime.Serialization.IFormatterConverter` interface that uses the `System.Convert` class and the `System.IConvertible` interface.</summary>
public class FormatterConverter {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.FormatterConverter` class.</summary>
  public FormatterConverter();

  /// <summary>Converts a value to the given `System.Type`.</summary>
  /// <param name="value">The object to convert.</param>
  /// <param name="type">The `System.Type` into which `value` is converted.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public object Convert(object value, Type type);

  /// <summary>Converts a value to the given `System.TypeCode`.</summary>
  /// <param name="value">The object to convert.</param>
  /// <param name="typeCode">The `System.TypeCode` into which `value` is converted.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value`, or `null` if the `type` parameter is `null`.</returns>
  public object Convert(object value, TypeCode typeCode);

  /// <summary>Converts a value to a `System.Boolean`.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public bool ToBoolean(object value);

  /// <summary>Converts a value to an 8-bit unsigned integer.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public byte ToByte(object value);

  /// <summary>Converts a value to a Unicode character.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public char ToChar(object value);

  /// <summary>Converts a value to a `System.DateTime`.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public DateTime ToDateTime(object value);

  /// <summary>Converts a value to a `System.Decimal`.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public decimal ToDecimal(object value);

  /// <summary>Converts a value to a double-precision floating-point number.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public double ToDouble(object value);

  /// <summary>Converts a value to a 16-bit signed integer.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public short ToInt16(object value);

  /// <summary>Converts a value to a 32-bit signed integer.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public int ToInt32(object value);

  /// <summary>Converts a value to a 64-bit signed integer.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public long ToInt64(object value);

  /// <summary>Converts a value to a `System.SByte`.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public sbyte ToSByte(object value);

  /// <summary>Converts a value to a single-precision floating-point number.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public float ToSingle(object value);

  /// <summary>Converts the specified object to a `System.String`.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public string ToString(object value);

  /// <summary>Converts a value to a 16-bit unsigned integer.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public ushort ToUInt16(object value);

  /// <summary>Converts a value to a 32-bit unsigned integer.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public uint ToUInt32(object value);

  /// <summary>Converts a value to a 64-bit unsigned integer.</summary>
  /// <param name="value">The object to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <returns>The converted `value` or `null` if the `type` parameter is `null`.</returns>
  public ulong ToUInt64(object value);
}
