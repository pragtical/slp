using System;

/// <summary>Defines methods that convert the value of the implementing reference or value type to a common language runtime type that has an equivalent value.</summary>
public interface IConvertible {

  /// <summary>Returns the `System.TypeCode` for this instance.</summary>
  /// <returns>The enumerated constant that is the `System.TypeCode` of the class or value type that implements this interface.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Converts the value of this instance to an equivalent Boolean value using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>A Boolean value equivalent to the value of this instance.</returns>
  public bool ToBoolean(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent 8-bit unsigned integer using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>An 8-bit unsigned integer equivalent to the value of this instance.</returns>
  public byte ToByte(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent Unicode character using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>A Unicode character equivalent to the value of this instance.</returns>
  public char ToChar(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent `System.DateTime` using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>A `System.DateTime` instance equivalent to the value of this instance.</returns>
  public DateTime ToDateTime(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent `System.Decimal` number using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>A `System.Decimal` number equivalent to the value of this instance.</returns>
  public decimal ToDecimal(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent double-precision floating-point number using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>A double-precision floating-point number equivalent to the value of this instance.</returns>
  public double ToDouble(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent 16-bit signed integer using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>An 16-bit signed integer equivalent to the value of this instance.</returns>
  public short ToInt16(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent 32-bit signed integer using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>An 32-bit signed integer equivalent to the value of this instance.</returns>
  public int ToInt32(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent 64-bit signed integer using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>An 64-bit signed integer equivalent to the value of this instance.</returns>
  public long ToInt64(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent 8-bit signed integer using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>An 8-bit signed integer equivalent to the value of this instance.</returns>
  public sbyte ToSByte(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent single-precision floating-point number using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>A single-precision floating-point number equivalent to the value of this instance.</returns>
  public float ToSingle(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent `System.String` using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>A `System.String` instance equivalent to the value of this instance.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an `System.Object` of the specified `System.Type` that has an equivalent value, using the specified culture-specific formatting information.</summary>
  /// <param name="conversionType">The `System.Type` to which the value of this instance is converted.</param>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>An `System.Object` instance of type `conversionType` whose value is equivalent to the value of this instance.</returns>
  public object ToType(Type conversionType, IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent 16-bit unsigned integer using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>An 16-bit unsigned integer equivalent to the value of this instance.</returns>
  public ushort ToUInt16(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent 32-bit unsigned integer using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>An 32-bit unsigned integer equivalent to the value of this instance.</returns>
  public uint ToUInt32(IFormatProvider provider);

  /// <summary>Converts the value of this instance to an equivalent 64-bit unsigned integer using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An `System.IFormatProvider` interface implementation that supplies culture-specific formatting information.</param>
  /// <returns>An 64-bit unsigned integer equivalent to the value of this instance.</returns>
  public ulong ToUInt64(IFormatProvider provider);
}
