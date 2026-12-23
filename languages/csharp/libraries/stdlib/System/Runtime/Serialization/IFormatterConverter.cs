using System.Runtime.Serialization;

/// <summary>Provides the connection between an instance of `System.Runtime.Serialization.SerializationInfo` and the formatter-provided class best suited to parse the data inside the `System.Runtime.Serialization.SerializationInfo`.</summary>
public interface IFormatterConverter {

  /// <summary>Converts a value to the given `System.Type`.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <param name="type">The `System.Type` into which `value` is to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public object Convert(object value, Type type);

  /// <summary>Converts a value to the given `System.TypeCode`.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <param name="typeCode">The `System.TypeCode` into which `value` is to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public object Convert(object value, TypeCode typeCode);

  /// <summary>Converts a value to a `System.Boolean`.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public bool ToBoolean(object value);

  /// <summary>Converts a value to an 8-bit unsigned integer.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public byte ToByte(object value);

  /// <summary>Converts a value to a Unicode character.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public char ToChar(object value);

  /// <summary>Converts a value to a `System.DateTime`.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public DateTime ToDateTime(object value);

  /// <summary>Converts a value to a `System.Decimal`.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public decimal ToDecimal(object value);

  /// <summary>Converts a value to a double-precision floating-point number.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public double ToDouble(object value);

  /// <summary>Converts a value to a 16-bit signed integer.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public short ToInt16(object value);

  /// <summary>Converts a value to a 32-bit signed integer.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public int ToInt32(object value);

  /// <summary>Converts a value to a 64-bit signed integer.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public long ToInt64(object value);

  /// <summary>Converts a value to a `System.SByte`.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public sbyte ToSByte(object value);

  /// <summary>Converts a value to a single-precision floating-point number.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public float ToSingle(object value);

  /// <summary>Converts a value to a `System.String`.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public string ToString(object value);

  /// <summary>Converts a value to a 16-bit unsigned integer.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public ushort ToUInt16(object value);

  /// <summary>Converts a value to a 32-bit unsigned integer.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public uint ToUInt32(object value);

  /// <summary>Converts a value to a 64-bit unsigned integer.</summary>
  /// <param name="value">The object to be converted.</param>
  /// <returns>The converted `value`.</returns>
  public ulong ToUInt64(object value);
}
