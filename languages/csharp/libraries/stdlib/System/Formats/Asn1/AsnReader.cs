using System.Formats.Asn1;

/// <summary>Represents a stateful, forward-only reader for BER-encoded, CER-encoded, or DER-encoded ASN.1 data.</summary>
public class AsnReader {

  /// <summary>Gets a value that indicates whether the reader has remaining data available to process.</summary>
  public bool HasData { get; }

  /// <summary>Gets the encoding rules in use by this reader.</summary>
  public AsnEncodingRules RuleSet { get; }

  /// <summary>Construct an `System.Formats.Asn1.AsnReader` over `data` with a given ruleset.</summary>
  /// <param name="data">The data to read.</param>
  /// <param name="ruleSet">The encoding constraints for the reader.</param>
  /// <param name="options">Additional options for the reader.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  public AsnReader(ReadOnlyMemory<byte> data, AsnEncodingRules ruleSet, AsnReaderOptions options = default);

  /// <summary>Clones the current reader.</summary>
  /// <returns>A clone of the current reader.</returns>
  public AsnReader Clone();

  /// <summary>Gets a `System.ReadOnlyMemory` view of the content octets (bytes) of the next encoded value without advancing the reader.</summary>
  /// <returns>The bytes of the contents octets of the next encoded value.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The reader is positioned at a point where the tag or length is invalid under the current encoding rules.</exception>
  public ReadOnlyMemory<byte> PeekContentBytes();

  /// <summary>Gets a `System.ReadOnlyMemory` view of the next encoded value without advancing the reader. For indefinite length encodings, this includes the End of Contents marker.</summary>
  /// <returns>The bytes of the next encoded value.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The reader is positioned at a point where the tag or length is invalid under the current encoding rules.</exception>
  public ReadOnlyMemory<byte> PeekEncodedValue();

  /// <summary>Reads the encoded tag at the next data position, without advancing the reader.</summary>
  /// <returns>The decoded tag value.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">A tag could not be decoded at the reader's current position.</exception>
  public Asn1Tag PeekTag();

  /// <summary>Reads the next value as a BIT STRING with a specified tag, returning the value in a byte array.</summary>
  /// <param name="unusedBitCount">On success, receives the number of bits in the last byte which were reported as "unused" by the writer.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 3).</param>
  /// <returns>A copy of the value in a newly allocated, precisely sized, array.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public byte[] ReadBitString(out int unusedBitCount, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a Boolean with a specified tag.</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 1).</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public bool ReadBoolean(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as character string with the specified tag and encoding type, returning the decoded value as a string.</summary>
  /// <param name="encodingType">One of the enumeration values representing the value type to process.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the universal tag that is appropriate to the requested encoding type.</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`encodingType` is not a known character string type.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The string did not successfully decode.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not the same as `encodingType`.</exception>
  public string ReadCharacterString(UniversalTagNumber encodingType, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Get a `System.ReadOnlyMemory` view of the next encoded value, and advance the reader past it. For an indefinite length encoding, this includes the End of Contents marker.</summary>
  /// <returns>A `System.ReadOnlyMemory` view of the next encoded value.</returns>
  public ReadOnlyMemory<byte> ReadEncodedValue();

  /// <summary>Reads the next value as an Enumerated with a specified tag, returning the contents as a `System.ReadOnlyMemory` over the original data.</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 10).</param>
  /// <returns>The bytes of the Enumerated value, in signed big-endian form.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public ReadOnlyMemory<byte> ReadEnumeratedBytes(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as an Enumerated with a specified tag, converting it to the non-[`System.FlagsAttribute`] enum specified by `enumType`.</summary>
  /// <param name="enumType">Type object representing the destination type.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 10).</param>
  /// <returns>The Enumerated value converted to a `enumType`.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The encoded value is too big to fit in a `enumType` value.</exception>
  /// <exception cref="T:System.ArgumentException">`enumType` is not an enum type. -or- `enumType` was declared with `System.FlagsAttribute`. -or- `enumType`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `enumType`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`enumType` is `null`.</exception>
  public Enum ReadEnumeratedValue(Type enumType, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as an Enumerated with a specified tag, converting it to the non-[`System.FlagsAttribute`] enum specified by `TEnum`.</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 10).</param>
  /// <returns>The Enumerated value converted to a `TEnum`.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The encoded value is too big to fit in a `TEnum` value.</exception>
  /// <exception cref="T:System.ArgumentException">`TEnum` is not an enum type. -or- `TEnum` was declared with `System.FlagsAttribute`. -or- `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public TEnum ReadEnumeratedValue<TEnum>(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a GeneralizedTime with a specified tag.</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 24).</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public DateTimeOffset ReadGeneralizedTime(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as an Integer with a specified tag.</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public BigInteger ReadInteger(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a Integer with a specified tag, returning the contents as a `System.ReadOnlyMemory` over the original data.</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>The bytes of the Integer value, in signed big-endian form.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public ReadOnlyMemory<byte> ReadIntegerBytes(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a NamedBitList with a specified tag.</summary>
  /// <param name="expectedTag">The tag to check for before reading.</param>
  /// <returns>The bits from the encoded value.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public BitArray ReadNamedBitList(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a NamedBitList with a specified tag, converting it to the [`System.FlagsAttribute`] enum specified by `flagsEnumType`.</summary>
  /// <param name="flagsEnumType">Type object representing the destination type.</param>
  /// <param name="expectedTag">The tag to check for before reading.</param>
  /// <returns>The NamedBitList value converted to a `flagsEnumType`.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The encoded value is too big to fit in a `flagsEnumType` value.</exception>
  /// <exception cref="T:System.ArgumentException">`flagsEnumType` is not an enum type. -or- `flagsEnumType` was not declared with `System.FlagsAttribute` -or- `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`flagsEnumType` is `null`</exception>
  public Enum ReadNamedBitListValue(Type flagsEnumType, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a NamedBitList with a specified tag, converting it to the [`System.FlagsAttribute`] enum specified by `TFlagsEnum`.</summary>
  /// <param name="expectedTag">The tag to check for before reading.</param>
  /// <returns>The NamedBitList value converted to a `TFlagsEnum`.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The encoded value is too big to fit in a `TFlagsEnum` value.</exception>
  /// <exception cref="T:System.ArgumentException">`TFlagsEnum` is not an enum type. -or- `TFlagsEnum` was not declared with `System.FlagsAttribute` -or- `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public TFlagsEnum ReadNamedBitListValue<TFlagsEnum>(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a NULL with a specified tag.</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 5).</param>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void ReadNull(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as an OBJECT IDENTIFIER with a specified tag, returning the value in a dotted decimal format string.</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 6).</param>
  /// <returns>The decoded object identifier in the dotted-decimal notation.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public string ReadObjectIdentifier(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as an OCTET STRING with tag UNIVERSAL 4, returning the value in a byte array.</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 4).</param>
  /// <returns>A copy of the value in a newly allocated, precisely sized, array.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public byte[] ReadOctetString(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a SEQUENCE or SEQUENCE-OF with the specified tag and returns the result as a new reader positioned at the first value in the sequence (or with `System.Formats.Asn1.AsnReader.HasData` == `false`).</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 16).</param>
  /// <returns>A new reader positioned at the first value in the sequence (or with `System.Formats.Asn1.AsnReader.HasData` == `false`).</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public AsnReader ReadSequence(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a SET-OF with the specified tag and returns the result as a new reader positioned at the first value in the set-of (or with `System.Formats.Asn1.AsnReader.HasData` == `false`).</summary>
  /// <param name="skipSortOrderValidation">`true` to always accept the data in the order it is presented, `false` to verify that the data is sorted correctly when the encoding rules say sorting was required (CER and DER).</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 17).</param>
  /// <returns>A new reader positioned at the first value in the set-of (or with `System.Formats.Asn1.AsnReader.HasData` == `false`).</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public AsnReader ReadSetOf(bool skipSortOrderValidation, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a SET-OF with the specified tag and returns the result as a new reader positioned at the first value in the set-of (or with `System.Formats.Asn1.AsnReader.HasData` == `false`), using the `System.Formats.Asn1.AsnReaderOptions.SkipSetSortOrderVerification` value from the constructor (default `false`).</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 17).</param>
  /// <returns>A new reader positioned at the first value in the set-of (or with `System.Formats.Asn1.AsnReader.HasData` == `false`).</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public AsnReader ReadSetOf(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a UTCTime with a specified tag.</summary>
  /// <param name="twoDigitYearMax">The largest year to represent with this value.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 23).</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public DateTimeOffset ReadUtcTime(int twoDigitYearMax, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a UTCTime with a specified tag using the `System.Formats.Asn1.AsnReaderOptions.UtcTimeTwoDigitYearMax` value from options passed to the constructor (with a default of 2049).</summary>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 23).</param>
  /// <returns>The decoded value.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public DateTimeOffset ReadUtcTime(Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Throws a standardized `System.Formats.Asn1.AsnContentException` if the reader has remaining data, or performs no function if `System.Formats.Asn1.AsnReader.HasData` returns `false`.</summary>
  public void ThrowIfNotEmpty();

  /// <summary>Reads the next value as a BIT STRING with a specified tag, copying the value into a provided destination buffer.</summary>
  /// <param name="destination">The buffer in which to write.</param>
  /// <param name="unusedBitCount">On success, receives the number of bits in the last byte which were reported as "unused" by the writer.</param>
  /// <param name="bytesWritten">On success, receives the number of bytes written to `destination`.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 3).</param>
  /// <returns>`true` and advances the reader if `destination` had sufficient length to receive the value, otherwise `false` and the reader does not advance.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public bool TryReadBitString(Span<byte> destination, out int unusedBitCount, out int bytesWritten, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as character string with the specified tag and encoding type, copying the decoded value into a provided destination buffer.</summary>
  /// <param name="destination">The buffer in which to write.</param>
  /// <param name="encodingType">One of the enumeration values representing the value type to process.</param>
  /// <param name="charsWritten">On success, receives the number of chars written to `destination`.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the universal tag that is appropriate to the requested encoding type.</param>
  /// <returns>`true` and advances the reader if `destination` had sufficient length to receive the value, otherwise `false` and the reader does not advance.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`encodingType` is not a known character string type.</exception>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules. -or- The string did not successfully decode.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not the same as `encodingType`.</exception>
  public bool TryReadCharacterString(Span<char> destination, UniversalTagNumber encodingType, out int charsWritten, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as character string with the specified tag, copying the unprocessed bytes into a provided destination buffer.</summary>
  /// <param name="destination">The buffer in which to write.</param>
  /// <param name="expectedTag">The tag to check for before reading.</param>
  /// <param name="bytesWritten">On success, receives the number of bytes written to `destination`.</param>
  /// <returns>`true` and advances the reader if `destination` had sufficient length to receive the value, otherwise `false` and the reader does not advance.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not a character string tag type.</exception>
  public bool TryReadCharacterStringBytes(Span<byte> destination, Asn1Tag expectedTag, out int bytesWritten);

  /// <summary>Attempts to read the next value as an Integer with a specified tag, as a signed 32-bit value.</summary>
  /// <param name="value">On success, receives the decoded value.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>`false` and does not advance the reader if the value is not between `System.Int32.MinValue` and `System.Int32.MaxValue`, inclusive; otherwise `true` is returned and the reader advances.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public bool TryReadInt32(out int value, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to read the next value as an Integer with a specified tag, as a signed 64-bit value.</summary>
  /// <param name="value">On success, receives the decoded value.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>`false` and does not advance the reader if the value is not between `System.Int64.MinValue` and `System.Int64.MaxValue`, inclusive; otherwise `true` is returned and the reader advances.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public bool TryReadInt64(out long value, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as an OCTET STRING with a specified tag, copying the value into a provided destination buffer.</summary>
  /// <param name="destination">The buffer in which to write.</param>
  /// <param name="bytesWritten">On success, receives the number of bytes written to `destination`.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 4).</param>
  /// <returns>`true` and advances the reader if `destination` had sufficient length to receive the value, otherwise `false` and the reader does not advance.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public bool TryReadOctetString(Span<byte> destination, out int bytesWritten, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a BIT STRING with a specified tag, returning the contents as a `System.ReadOnlyMemory` over the original data.</summary>
  /// <param name="unusedBitCount">On success, receives the number of bits in the last byte which were reported as "unused" by the writer.</param>
  /// <param name="value">On success, receives a `System.ReadOnlyMemory` over the original data corresponding to the value of the BIT STRING.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 3).</param>
  /// <returns>`true` and advances the reader if the BIT STRING value had a primitive encoding, `false` and does not advance the reader if it had a constructed encoding.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public bool TryReadPrimitiveBitString(out int unusedBitCount, out ReadOnlyMemory<byte> value, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Reads the next value as a character with a specified tag, returning the contents as an unprocessed `System.ReadOnlyMemory` over the original data.</summary>
  /// <param name="expectedTag">The tag to check for before reading.</param>
  /// <param name="contents">On success, receives a `System.ReadOnlyMemory` over the original data corresponding to the value of the character string.</param>
  /// <returns>`true` and advances the reader if the character string value had a primitive encoding, `false` and does not advance the reader if it had a constructed encoding.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not a character string tag type.</exception>
  public bool TryReadPrimitiveCharacterStringBytes(Asn1Tag expectedTag, out ReadOnlyMemory<byte> contents);

  /// <summary>Attempts to read the next value as an OCTET STRING with a specified tag, returning the contents as a `System.ReadOnlyMemory` over the original data.</summary>
  /// <param name="contents">On success, receives a `System.ReadOnlyMemory` over the original data corresponding to the value of the OCTET STRING.</param>
  /// <param name="expectedTag">The tag to check for before reading.</param>
  /// <returns>`true` and advances the reader if the OCTET STRING value had a primitive encoding, `false` and does not advance the reader if it had a constructed encoding.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public bool TryReadPrimitiveOctetString(out ReadOnlyMemory<byte> contents, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to read the next value as an Integer with a specified tag, as an unsigned 32-bit value.</summary>
  /// <param name="value">On success, receives the decoded value.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>`false` and does not advance the reader if the value is not between `System.UInt32.MinValue` and `System.UInt32.MaxValue`, inclusive; otherwise `true` is returned and the reader advances.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public bool TryReadUInt32(out uint value, Nullable<Asn1Tag> expectedTag = default);

  /// <summary>Attempts to read the next value as an Integer with a specified tag, as an unsigned 64-bit value.</summary>
  /// <param name="value">On success, receives the decoded value.</param>
  /// <param name="expectedTag">The tag to check for before reading, or `null` for the default tag (Universal 2).</param>
  /// <returns>`false` and does not advance the reader if the value is not between `System.UInt64.MinValue` and `System.UInt64.MaxValue`, inclusive; otherwise `true` is returned and the reader advances.</returns>
  /// <exception cref="T:System.Formats.Asn1.AsnContentException">The next value does not have the correct tag. -or- The length encoding is not valid under the current encoding rules. -or- The contents are not valid under the current encoding rules.</exception>
  /// <exception cref="T:System.ArgumentException">`expectedTag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `expectedTag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public bool TryReadUInt64(out ulong value, Nullable<Asn1Tag> expectedTag = default);
}
