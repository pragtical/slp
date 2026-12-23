using System.Reflection.Metadata.Ecma335;

/// <summary>Use `ScalarEncoder` from `System.Reflection.Metadata.Ecma335.ScalarEncoder`.</summary>
public struct ScalarEncoder {

  /// <summary>Access the `BlobBuilder` property `ScalarEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new ScalarEncoder(builder)`.</summary>
  public ScalarEncoder(BlobBuilder builder);

  /// <summary>Encodes a constant literal.</summary>
  /// <param name="value">A constant of type `System.Boolean`, `System.Byte`, `System.SByte`, `System.Int16`, `System.UInt16`, `System.Int32`, `System.UInt32`, `System.Int64`, `System.UInt64`, `System.Single`, `System.Double`, `System.Char` (encoded as a two-byte Unicode character), `System.String` (encoded as SerString), or `System.Enum` (encoded as the underlying integer value).</param>
  /// <exception cref="T:System.ArgumentException">Unexpected constant type.</exception>
  public void Constant(object value);

  /// <summary>Encodes a `null` literal of type `System.Array`.</summary>
  public void NullArray();

  /// <summary>Encodes a literal of type `System.Type` (which can possibly be `null`).</summary>
  /// <param name="serializedTypeName">The name of the type, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`serializedTypeName` is empty.</exception>
  public void SystemType(string serializedTypeName);
}
