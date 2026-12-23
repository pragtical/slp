using System.Formats.Asn1;

/// <summary>Represents an ASN.1 tag, as described in ITU-T Recommendation X.680.</summary>
public struct Asn1Tag {

  /// <summary>Represents the universal class tag for a Boolean value.</summary>
  public static Asn1Tag Boolean;

  /// <summary>Represents the universal class tag for a Bit String value under a constructed encoding.</summary>
  public static Asn1Tag ConstructedBitString;

  /// <summary>Represents the universal class tag for a Octet String value under a constructed encoding.</summary>
  public static Asn1Tag ConstructedOctetString;

  /// <summary>Represents the universal class tag for an Enumerated value.</summary>
  public static Asn1Tag Enumerated;

  /// <summary>Represents the universal class tag for a GeneralizedTime value.</summary>
  public static Asn1Tag GeneralizedTime;

  /// <summary>Represents the universal class tag for an Integer value.</summary>
  public static Asn1Tag Integer;

  /// <summary>Represents the universal class tag for a `Null` value.</summary>
  public static Asn1Tag Null;

  /// <summary>Represents the universal class tag for an Object Identifier value.</summary>
  public static Asn1Tag ObjectIdentifier;

  /// <summary>Represents the universal class tag for a Bit String value under a primitive encoding.</summary>
  public static Asn1Tag PrimitiveBitString;

  /// <summary>Represents the universal class tag for an Octet String value under a primitive encoding.</summary>
  public static Asn1Tag PrimitiveOctetString;

  /// <summary>Represents the universal class tag for a Sequence value (always a constructed encoding).</summary>
  public static Asn1Tag Sequence;

  /// <summary>Represents the universal class tag for a SetOf value (always a constructed encoding).</summary>
  public static Asn1Tag SetOf;

  /// <summary>Represents the universal class tag for a UtcTime value.</summary>
  public static Asn1Tag UtcTime;

  /// <summary>Gets a value that indicates whether the tag represents a constructed encoding (`true`), or a primitive encoding (`false`).</summary>
  public bool IsConstructed { get; }

  /// <summary>Gets the tag class to which this tag belongs.</summary>
  public TagClass TagClass { get; }

  /// <summary>Gets the numeric value for this tag.</summary>
  public int TagValue { get; }

  /// <summary>Creates an `System.Formats.Asn1.Asn1Tag` for a specified value within a specified tag class.</summary>
  /// <param name="tagClass">The tag class for this tag.</param>
  /// <param name="tagValue">The numeric value for this tag.</param>
  /// <param name="isConstructed">`true` for a constructed tag, `false` for a primitive tag.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`tagClass` is not a known value. -or- `tagValue` is negative.</exception>
  public Asn1Tag(TagClass tagClass, int tagValue, bool isConstructed = false);

  /// <summary>Creates an `System.Formats.Asn1.Asn1Tag` for a tag from the UNIVERSAL class.</summary>
  /// <param name="universalTagNumber">One of the enumeration values that specifies the semantic type for this tag.</param>
  /// <param name="isConstructed">`true` for a constructed tag, `false` for a primitive tag.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`universalTagNumber` is not a known value.</exception>
  public Asn1Tag(UniversalTagNumber universalTagNumber, bool isConstructed = false);

  /// <summary>Produces a tag with the same `System.Formats.Asn1.Asn1Tag.TagClass` and `System.Formats.Asn1.Asn1Tag.TagValue` values, but whose `System.Formats.Asn1.Asn1Tag.IsConstructed` is `true`.</summary>
  /// <returns>A tag with the same `System.Formats.Asn1.Asn1Tag.TagClass` and `System.Formats.Asn1.Asn1Tag.TagValue` values, but whose `System.Formats.Asn1.Asn1Tag.IsConstructed` is `true`.</returns>
  public Asn1Tag AsConstructed();

  /// <summary>Produces a tag with the same `System.Formats.Asn1.Asn1Tag.TagClass` and `System.Formats.Asn1.Asn1Tag.TagValue` values, but whose `System.Formats.Asn1.Asn1Tag.IsConstructed` is `false`.</summary>
  /// <returns>A tag with the same `System.Formats.Asn1.Asn1Tag.TagClass` and `System.Formats.Asn1.Asn1Tag.TagValue` values, but whose `System.Formats.Asn1.Asn1Tag.IsConstructed` is `false`.</returns>
  public Asn1Tag AsPrimitive();

  /// <summary>Reports the number of bytes required for the BER-encoding of this tag.</summary>
  /// <returns>The number of bytes required for the BER-encoding of this tag.</returns>
  public int CalculateEncodedSize();

  /// <summary>Reads a BER-encoded tag that starts at `source`.</summary>
  /// <param name="source">The read-only byte sequence whose beginning is a BER-encoded tag.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of bytes that contributed to the encoded tag. This parameter is treated as uninitialized.</param>
  /// <returns>The decoded tag.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The provided data does not decode to a tag.</exception>
  public static Asn1Tag Decode(ReadOnlySpan<byte> source, out int bytesConsumed);

  /// <summary>Writes the BER-encoded form of this tag to `destination`.</summary>
  /// <param name="destination">The start of where the encoded tag should be written.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  /// <exception cref="T:System.ArgumentException">`destination`.`System.Span.Length` &lt; `System.Formats.Asn1.Asn1Tag.CalculateEncodedSize`.</exception>
  public int Encode(Span<byte> destination);

  /// <summary>Tests if `other` has the same encoding as this tag.</summary>
  /// <param name="other">The tag to test for equality.</param>
  /// <returns>`true` if `other` has the same values for `System.Formats.Asn1.Asn1Tag.TagClass`, `System.Formats.Asn1.Asn1Tag.TagValue`, and `System.Formats.Asn1.Asn1Tag.IsConstructed`; `false` otherwise.</returns>
  public bool Equals(Asn1Tag other);

  /// <summary>Tests if `obj` is an `System.Formats.Asn1.Asn1Tag` with the same encoding as this tag.</summary>
  /// <param name="obj">The object to test for value equality.</param>
  /// <returns>`false` if `obj` is not an `System.Formats.Asn1.Asn1Tag`, `System.Formats.Asn1.Asn1Tag.Equals(System.Formats.Asn1.Asn1Tag)` otherwise.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Tests if `other` has the same `System.Formats.Asn1.Asn1Tag.TagClass` and `System.Formats.Asn1.Asn1Tag.TagValue` values as this tag, and does not compare `System.Formats.Asn1.Asn1Tag.IsConstructed`.</summary>
  /// <param name="other">Tag to test for concept equality.</param>
  /// <returns>`true` if `other` has the same `System.Formats.Asn1.Asn1Tag.TagClass` and `System.Formats.Asn1.Asn1Tag.TagValue` as this tag, `false` otherwise.</returns>
  public bool HasSameClassAndValue(Asn1Tag other);

  /// <summary>Provides a text representation of this tag suitable for debugging.</summary>
  /// <returns>A text representation of this tag suitable for debugging.</returns>
  public string ToString();

  /// <summary>Attempts to read a BER-encoded tag that starts at `source`.</summary>
  /// <param name="source">The read-only byte sequence whose beginning is a BER-encoded tag.</param>
  /// <param name="tag">The decoded tag.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of bytes that contributed to the encoded tag, 0 on failure. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if a tag was correctly decoded; otherwise, `false`.</returns>
  public static bool TryDecode(ReadOnlySpan<byte> source, out Asn1Tag tag, out int bytesConsumed);

  /// <summary>Attempts to write the BER-encoded form of this tag to `destination`.</summary>
  /// <param name="destination">The start of where the encoded tag should be written.</param>
  /// <param name="bytesWritten">Receives the value from `System.Formats.Asn1.Asn1Tag.CalculateEncodedSize` on success, 0 on failure.</param>
  /// <returns>`false` if `destination`.`System.Span.Length` &lt; `System.Formats.Asn1.Asn1Tag.CalculateEncodedSize`(), `true` otherwise.</returns>
  public bool TryEncode(Span<byte> destination, out int bytesWritten);
}
