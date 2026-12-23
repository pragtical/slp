using System.Formats.Asn1;

/// <summary>Provides stateless methods for decoding BER-encoded, CER-encoded, and DER-encoded ASN.1 data.</summary>
public class AsnDecoder {

  /// <summary>Decodes the data in `source` as a length value under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of bytes from the beginning of `source` that contributed to the length. This parameter is treated as uninitialized.</param>
  /// <returns>The decoded value of the length, or `null` if the encoded length represents the indefinite length.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not a known `System.Formats.Asn1.AsnEncodingRules` value.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">`source` does not decode as a length under the specified encoding rules.</exception>
  public static Nullable<int> DecodeLength(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed);

  /// <summary>Reads a Bit String value from `source` with a specified tag under the specified encoding rules, returning the contents in a new array.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="unusedBitCount">On success, receives the number of bits in the last byte which were reported as "unused" by the writer. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 3).</param>
  /// <returns>An array containing the contents of the Bit String value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static byte[] ReadBitString(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int unusedBitCount, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a Boolean value from `source` with a specified tag under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 1).</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static bool ReadBoolean(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as character string with the specified tag and encoding type, returning the decoded string.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="encodingType">One of the enumeration values which represents the value type to process.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the universal tag that is appropriate to the requested encoding type.</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined. -or- `encodingType` is not a known character string type.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The string did not successfully decode.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not the same as `encodingType`.</exception>
  public static string ReadCharacterString(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, UniversalTagNumber encodingType, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Locates the contents range for the encoded value at the beginning of the `source` buffer using the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="contentOffset">When this method returns, contains the offset of the content payload relative to the start of `source`. This parameter is treated as uninitialized.</param>
  /// <param name="contentLength">When this method returns, contains the number of bytes in the content payload (which may be 0). This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, contains the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <returns>The tag identifying the content.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">`source` does not represent a value encoded under the specified encoding rules.</exception>
  public static Asn1Tag ReadEncodedValue(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int contentOffset, out int contentLength, out int bytesConsumed);

  /// <summary>Reads an Enumerated value from `source` with a specified tag under the specified encoding rules, returning the contents as a slice of the buffer.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 10).</param>
  /// <returns>The slice of the buffer containing the bytes of the Enumerated value, in signed big-endian form.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static ReadOnlySpan<byte> ReadEnumeratedBytes(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads an Enumerated from `source` with a specified tag under the specified encoding rules, converting it to the non-[`System.FlagsAttribute`] enum specified by `enumType`.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="enumType">Type object representing the destination type.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 10).</param>
  /// <returns>The Enumerated value converted to a `enumType`.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The encoded value is too big to fit in a `enumType` value.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an enum type. -or- `enumType` was declared with `System.FlagsAttribute`. -or- `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  public static Enum ReadEnumeratedValue(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, Type enumType, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads an Enumerated from `source` with a specified tag under the specified encoding rules, converting it to the non-[`System.FlagsAttribute`] enum specified by `TEnum`.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 10).</param>
  /// <returns>The Enumerated value converted to a `TEnum`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The encoded value is too big to fit in a `TEnum` value.</exception>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an enum type. -or- `TEnum` was declared with `System.FlagsAttribute`. -or- `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static TEnum ReadEnumeratedValue<TEnum>(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a GeneralizedTime value from `source` with a specified tag under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 24).</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static DateTimeOffset ReadGeneralizedTime(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads an Integer value from `source` with a specified tag under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>The decoded numeric value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static BigInteger ReadInteger(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads an Integer value from `source` with a specified tag under the specified encoding rules, returning the contents as a slice of the buffer.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>The slice of the buffer containing the bytes of the Integer value, in signed big-endian form.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static ReadOnlySpan<byte> ReadIntegerBytes(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a NamedBitList from `source` with a specified tag under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 3).</param>
  /// <returns>The bits from the encoded value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static BitArray ReadNamedBitList(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a NamedBitList from `source` with a specified tag under the specified encoding rules, converting it to the [`System.FlagsAttribute`] enum specified by `flagsEnumType`.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="flagsEnumType">Type object representing the destination type.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 3).</param>
  /// <returns>The NamedBitList value converted to a `flagsEnumType`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- - The encoded value is too big to fit in a `flagsEnumType` value.</exception>
  /// <exception cref="T:System.ArgumentException">`flagsEnumType` is not an enum type. -or- `flagsEnumType` was not declared with `System.FlagsAttribute` -or- `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`flagsEnumType` is `null`</exception>
  public static Enum ReadNamedBitListValue(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, Type flagsEnumType, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a NamedBitList from `source` with a specified tag under the specified encoding rules, converting it to the [`System.FlagsAttribute`] enum specified by `TFlagsEnum`.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 3).</param>
  /// <returns>The NamedBitList value converted to a `TFlagsEnum`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The encoded value is too big to fit in a `TFlagsEnum` value.</exception>
  /// <exception cref="T:System.ArgumentException">`TFlagsEnum` is not an enum type. -or- `TFlagsEnum` was not declared with `System.FlagsAttribute` -or- `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static TFlagsEnum ReadNamedBitListValue<TFlagsEnum>(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a Null value from `source` with a specified tag under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 5).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static void ReadNull(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads an Object Identifier value from `source` with a specified tag under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 6).</param>
  /// <returns>The decoded object identifier in the dotted-decimal notation.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static string ReadObjectIdentifier(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads an Octet String value from `source` with a specified tag under the specified encoding rules, returning the contents in a new array.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 4).</param>
  /// <returns>An array containing the contents of the Octet String value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static byte[] ReadOctetString(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a Sequence or Sequence-Of value from `source` with a specified tag under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="contentOffset">When this method returns, the offset of the content payload relative to the start of `source`. This parameter is treated as uninitialized.</param>
  /// <param name="contentLength">When this method returns, the number of bytes in the content payload (which may be 0). This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 16).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static void ReadSequence(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int contentOffset, out int contentLength, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a Set-Of value from `source` with a specified tag under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="contentOffset">When this method returns, the offset of the content payload relative to the start of `source`. This parameter is treated as uninitialized.</param>
  /// <param name="contentLength">When this method returns, the number of bytes in the content payload (which may be 0). This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="skipSortOrderValidation">`true` to always accept the data in the order it is presented, `false` to verify that the data is sorted correctly when the encoding rules say sorting was required (CER and DER).</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 17).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static void ReadSetOf(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int contentOffset, out int contentLength, out int bytesConsumed, bool skipSortOrderValidation = false, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a UtcTime value from `source` with a specified tag under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="twoDigitYearMax">The largest year to represent with this value. The default value, 2049, represents the 1950-2049 range for X.509 certificates.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 23).</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined. -or- `twoDigitYearMax` is not in the range [99, 9999].</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static DateTimeOffset ReadUtcTime(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int bytesConsumed, int twoDigitYearMax = 2049, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to decode the data in `source` as a length value under the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="decodedLength">When this method returns, contains the decoded value of the length, or `null` if the encoded length represents the indefinite length. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of bytes from the beginning of `source` that contributed to the length. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if the buffer represents a valid length under the specified encoding rules; otherwise, `false`</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not a known `System.Formats.Asn1.AsnEncodingRules` value.</exception>
  public static bool TryDecodeLength(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out Nullable<int> decodedLength, out int bytesConsumed);

  /// <summary>Attempts to copy a Bit String value from `source` with a specified tag under the specified encoding rules into `destination`.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="destination">The buffer in which to write.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="unusedBitCount">On success, receives the number of bits in the last byte which were reported as "unused" by the writer. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="bytesWritten">When this method returns, the total number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 3).</param>
  /// <returns>`true` if `destination` is large enough to receive the value of the Bit String; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method. -or- `destination` overlaps `source`.</exception>
  public static bool TryReadBitString(ReadOnlySpan<byte> source, Span<byte> destination, AsnEncodingRules ruleSet, out int unusedBitCount, out int bytesConsumed, out int bytesWritten, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads a character string value from `source` with a specified tag under the specified encoding rules, copying the decoded string into a provided destination buffer.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="destination">The buffer in which to write.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="encodingType">One of the enumeration values which represents the value type to process.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="charsWritten">When this method returns, the number of chars written to `destination`. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the universal tag that is appropriate to the requested encoding type.</param>
  /// <returns>`true` and advances the reader if `destination` had sufficient length to receive the value, otherwise `false` and the reader does not advance.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined. -or- `encodingType` is not a known character string type.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The string did not successfully decode.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not the same as `encodingType`.</exception>
  public static bool TryReadCharacterString(ReadOnlySpan<byte> source, Span<char> destination, AsnEncodingRules ruleSet, UniversalTagNumber encodingType, out int bytesConsumed, out int charsWritten, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to read a character string value from `source` with a specified tag under the specified encoding rules, copying the unprocessed bytes into the provided destination buffer.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="destination">The buffer in which to write.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="expectedTag">The tag to check for before reading.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="bytesWritten">On success, receives the number of bytes written to `destination`.</param>
  /// <returns>`true` if `destination` is large enough to receive the value of the unprocessed character string; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not a character string tag type. -or- `destination` overlaps `source`.</exception>
  public static bool TryReadCharacterStringBytes(ReadOnlySpan<byte> source, Span<byte> destination, AsnEncodingRules ruleSet, Asn1Tag expectedTag, out int bytesConsumed, out int bytesWritten);

  /// <summary>Attempts to locate the contents range for the encoded value at the beginning of the `source` buffer using the specified encoding rules.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="tag">When this method returns, contains the tag identifying the content. This parameter is treated as uninitialized.</param>
  /// <param name="contentOffset">When this method returns, contains the offset of the content payload relative to the start of `source`. This parameter is treated as uninitialized.</param>
  /// <param name="contentLength">When this method returns, contains the number of bytes in the content payload (which may be 0). This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, contains the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if `source` represents a valid structural encoding for the specified encoding rules; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  public static bool TryReadEncodedValue(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out Asn1Tag tag, out int contentOffset, out int contentLength, out int bytesConsumed);

  /// <summary>Attempts to read an Integer value from `source` with a specified tag under the specified encoding rules as a signed 32-bit value.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="value">On success, receives the interpreted numeric value. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>`true` if the Integer represents value is between `System.Int32.MinValue` and `System.Int32.MaxValue`, inclusive; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static bool TryReadInt32(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int value, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to read an Integer value from `source` with a specified tag under the specified encoding rules as a signed 64-bit value.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="value">On success, receives the interpreted numeric value. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>`true` if the Integer represents value is between `System.Int64.MinValue` and `System.Int64.MaxValue`, inclusive; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static bool TryReadInt64(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out long value, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to get an Octet String value from `source` with a specified tag under the specified encoding rules, copying the value into the provided destination buffer.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="destination">The buffer in which to write.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="bytesWritten">When this method returns, the total number of bytes written to `destination`. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 4).</param>
  /// <returns>`true` if `destination` is large enough to receive the value of the Octet String; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method. -or- `destination` overlaps `source`.</exception>
  public static bool TryReadOctetString(ReadOnlySpan<byte> source, Span<byte> destination, AsnEncodingRules ruleSet, out int bytesConsumed, out int bytesWritten, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to get a Bit String value from `source` with a specified tag under the specified encoding rules, if the value is contained in a single (primitive) encoding.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="unusedBitCount">On success, receives the number of bits in the last byte which were reported as "unused" by the writer. This parameter is treated as uninitialized.</param>
  /// <param name="value">On success, receives a slice of the input buffer that corresponds to the value of the Bit String. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 3).</param>
  /// <returns>`true` if the Bit String value has a primitive encoding and all of the bits reported as unused are set to 0; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static bool TryReadPrimitiveBitString(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out int unusedBitCount, out ReadOnlySpan<byte> value, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to get an unprocessed character string value from `source` with a specified tag under the specified encoding rules, if the value is contained in a single (primitive) encoding.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="expectedTag">The tag to check for before reading.</param>
  /// <param name="value">On success, receives a slice of the input buffer that corresponds to the value of the Bit String. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if the character string value has a primitive encoding; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not a character string tag type.</exception>
  public static bool TryReadPrimitiveCharacterStringBytes(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, Asn1Tag expectedTag, out ReadOnlySpan<byte> value, out int bytesConsumed);

  /// <summary>Attempts to get an Octet String value from `source` with a specified tag under the specified encoding rules, if the value is contained in a single (primitive) encoding.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="value">On success, receives a slice of the input buffer that corresponds to the value of the Octet String. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 4).</param>
  /// <returns>`true` if the Octet String value has a primitive encoding; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static bool TryReadPrimitiveOctetString(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out ReadOnlySpan<byte> value, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to read an Integer value from `source` with a specified tag under the specified encoding rules as an unsigned 32-bit value.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="value">On success, receives the interpreted numeric value. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>`true` if the Integer represents value is between `System.UInt32.MinValue` and `System.UInt32.MaxValue`, inclusive; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static bool TryReadUInt32(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out uint value, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to read an Integer value from `source` with a specified tag under the specified encoding rules as an unsigned 64-bit value.</summary>
  /// <param name="source">The buffer containing encoded data.</param>
  /// <param name="ruleSet">The encoding constraints to use when interpreting the data.</param>
  /// <param name="value">On success, receives the interpreted numeric value. This parameter is treated as uninitialized.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes for the encoded value. This parameter is treated as uninitialized.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>`true` if the Integer represents value is between `System.UInt64.MinValue` and `System.UInt64.MaxValue`, inclusive; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public static bool TryReadUInt64(ReadOnlySpan<byte> source, AsnEncodingRules ruleSet, out ulong value, out int bytesConsumed, Nullable<Asn1Tag> expectedTag = default);
}
