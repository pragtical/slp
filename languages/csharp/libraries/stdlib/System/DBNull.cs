using System;

/// <summary>Represents a nonexistent value. This class cannot be inherited.</summary>
public class DBNull {

  /// <summary>Represents the sole instance of the `System.DBNull` class.</summary>
  public static DBNull Value;

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and returns the data needed to serialize the `System.DBNull` object.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object containing information required to serialize the `System.DBNull` object.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` object containing the source and destination of the serialized stream associated with the `System.DBNull` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Gets the `System.TypeCode` value for `System.DBNull`.</summary>
  /// <returns>The `System.TypeCode` value for `System.DBNull`, which is `System.TypeCode.DBNull`.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Returns an empty string (`System.String.Empty`).</summary>
  /// <returns>An empty string (`System.String.Empty`).</returns>
  public string ToString();

  /// <summary>Returns an empty string using the specified `System.IFormatProvider`.</summary>
  /// <param name="provider">The `System.IFormatProvider` to be used to format the return value. -or- `null` to obtain the format information from the current locale setting of the operating system.</param>
  /// <returns>An empty string (`System.String.Empty`).</returns>
  public string ToString(IFormatProvider provider);
}
