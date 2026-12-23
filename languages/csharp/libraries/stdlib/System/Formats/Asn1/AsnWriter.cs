using System.Formats.Asn1;

/// <summary>A writer for BER-encoded, CER-encoded, and DER-encoded ASN.1 data.</summary>
public class AsnWriter {

  /// <summary>Gets the encoding rules in use by this writer.</summary>
  public AsnEncodingRules RuleSet { get; }

  /// <summary>Creates a new `System.Formats.Asn1.AsnWriter` with a given set of encoding rules.</summary>
  /// <param name="ruleSet">The encoding constraints for the writer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined.</exception>
  public AsnWriter(AsnEncodingRules ruleSet);

  /// <summary>Initializes a new instance of `System.Formats.Asn1.AsnWriter` with a given set of encoding rules and an initial capacity.</summary>
  /// <param name="ruleSet">The encoding constraints for the writer.</param>
  /// <param name="initialCapacity">The minimum capacity with which to initialize the underlying buffer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ruleSet` is not defined. -or- `initialCapacity` is a negative number.</exception>
  public AsnWriter(AsnEncodingRules ruleSet, int initialCapacity);

  /// <summary>Copies the value of this writer into another.</summary>
  /// <param name="destination">The writer to receive the value.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A `System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})` has not been closed via `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`. -or- This writer is empty. -or- This writer represents more than one top-level value. -or- This writer's value is encoded in a manner that is not compatible with the ruleset for the destination writer.</exception>
  public void CopyTo(AsnWriter destination);

  /// <summary>Returns a new array containing the encoded value.</summary>
  /// <returns>A precisely-sized array containing the encoded value.</returns>
  /// <exception cref="T:System.InvalidOperationException">A `System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})` has not been closed via `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</exception>
  public byte[] Encode();

  /// <summary>Writes the encoded representation of the data to `destination`.</summary>
  /// <param name="destination">The buffer in which to write.</param>
  /// <returns>The number of bytes written to `destination`.</returns>
  /// <exception cref="T:System.InvalidOperationException">A `System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})` has not been closed via `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</exception>
  public int Encode(Span<byte> destination);

  /// <summary>Determines if `System.Formats.Asn1.AsnWriter.Encode` would produce an output identical to `other`.</summary>
  /// <returns>`true` if the pending encoded data is identical to `other`, `false` otherwise.</returns>
  /// <exception cref="T:System.ArgumentNullException">`other` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A `System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})` has not been closed via `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</exception>
  public bool EncodedValueEquals(AsnWriter other);

  /// <summary>Determines if `System.Formats.Asn1.AsnWriter.Encode` would produce an output identical to `other`.</summary>
  /// <returns>`true` if the pending encoded data is identical to `other`, `false` otherwise.</returns>
  /// <exception cref="T:System.InvalidOperationException">A `System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})` has not been closed via `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</exception>
  public bool EncodedValueEquals(ReadOnlySpan<byte> other);

  /// <summary>Provides the encoded representation of the data to the specified callback.</summary>
  /// <param name="encodeCallback">The callback that receives the encoded data.</param>
  /// <returns>Returns the value returned from `encodeCallback`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`encodeCallback` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A `System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})` has not been closed via `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</exception>
  public TReturn Encode<TReturn>(Func<ReadOnlySpan<byte>,TReturn> encodeCallback);

  /// <summary>Provides the encoded representation of the data to the specified callback.</summary>
  /// <param name="encodeCallback">The callback that receives the encoded data.</param>
  /// <param name="state">The state to pass to `encodeCallback`.</param>
  /// <exception cref="T:System.ArgumentNullException">`encodeCallback` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A `System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})` has not been closed via `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</exception>
  public void Encode<TState>(TState state, Action<TState,ReadOnlySpan<byte>> encodeCallback);

  /// <summary>Provides the encoded representation of the data to the specified callback.</summary>
  /// <param name="encodeCallback">The callback that receives the encoded data.</param>
  /// <param name="state">The state to pass to `encodeCallback`.</param>
  /// <returns>Returns the value returned from `encodeCallback`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`encodeCallback` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A `System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})` has not been closed via `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</exception>
  public TReturn Encode<TState,TReturn>(TState state, Func<TState,ReadOnlySpan<byte>,TReturn> encodeCallback);

  /// <summary>Gets the number of bytes that would be written by `System.Formats.Asn1.AsnWriter.TryEncode(System.Span{System.Byte},System.Int32@)`.</summary>
  /// <returns>The number of bytes that would be written by `System.Formats.Asn1.AsnWriter.TryEncode(System.Span{System.Byte},System.Int32@)`.</returns>
  /// <exception cref="T:System.InvalidOperationException">`System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})`, `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`, or `System.Formats.Asn1.AsnWriter.PushOctetString(System.Nullable{System.Formats.Asn1.Asn1Tag})` was called without the corresponding Pop method.</exception>
  public int GetEncodedLength();

  /// <summary>Indicate that the open Octet String with the tag UNIVERSAL 4 is closed, returning the writer to the parent context.</summary>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 4).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.InvalidOperationException">the writer is not currently positioned within an Octet String with the specified tag.</exception>
  public void PopOctetString(Nullable<Asn1Tag> tag = default);

  /// <summary>Indicate that the open Sequence with the specified tag is closed, returning the writer to the parent context.</summary>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 16).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.InvalidOperationException">the writer is not currently positioned within a Sequence with the specified tag.</exception>
  public void PopSequence(Nullable<Asn1Tag> tag = default);

  /// <summary>Indicate that the open Set-Of with the specified tag is closed, returning the writer to the parent context.</summary>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 17).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.InvalidOperationException">the writer is not currently positioned within a Set-Of with the specified tag.</exception>
  public void PopSetOf(Nullable<Asn1Tag> tag = default);

  /// <summary>Begin writing an Octet String value with a specified tag.</summary>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 4).</param>
  /// <returns>A disposable value which will automatically call `System.Formats.Asn1.AsnWriter.PopOctetString(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</returns>
  public Scope PushOctetString(Nullable<Asn1Tag> tag = default);

  /// <summary>Begin writing a Sequence with a specified tag.</summary>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 16).</param>
  /// <returns>A disposable value which will automatically call `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</returns>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public Scope PushSequence(Nullable<Asn1Tag> tag = default);

  /// <summary>Begin writing a Set-Of with a specified tag.</summary>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 17).</param>
  /// <returns>A disposable value which will automatically call `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</returns>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public Scope PushSetOf(Nullable<Asn1Tag> tag = default);

  /// <summary>Resets the writer to have no data, without releasing resources.</summary>
  public void Reset();

  /// <summary>Attempts to write the encoded representation of the data to `destination`.</summary>
  /// <param name="destination">The buffer in which to write.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written to `destination`.</param>
  /// <returns>`true` if the encode succeeded, `false` if `destination` is too small.</returns>
  /// <exception cref="T:System.InvalidOperationException">A `System.Formats.Asn1.AsnWriter.PushSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PushSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})` has not been closed via `System.Formats.Asn1.AsnWriter.PopSequence(System.Nullable{System.Formats.Asn1.Asn1Tag})` or `System.Formats.Asn1.AsnWriter.PopSetOf(System.Nullable{System.Formats.Asn1.Asn1Tag})`.</exception>
  public bool TryEncode(Span<byte> destination, out int bytesWritten);

  /// <summary>Write a Bit String value with a specified tag.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="unusedBitCount">The number of trailing bits which are not semantic.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 3).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method. -or- `value` has length 0 and `unusedBitCount` is not 0 -or- `value` is not empty and any of the bits identified by `unusedBitCount` is set.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`unusedBitCount` is not in the range [0,7].</exception>
  public void WriteBitString(ReadOnlySpan<byte> value, int unusedBitCount = 0, Nullable<Asn1Tag> tag = default);

  /// <summary>Write a Boolean value with a specified tag.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 1).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteBoolean(bool value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write the provided string using the specified encoding type using the specified tag corresponding to the encoding type.</summary>
  /// <param name="encodingType">One of the enumeration values representing the encoding to use.</param>
  /// <param name="str">The string to write.</param>
  /// <param name="tag">The tag to write, or `null` for the universal tag that is appropriate to the requested encoding type.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`encodingType` is not a restricted character string encoding type. -or- `encodingType` is a restricted character string encoding type that is not currently supported by this method.</exception>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteCharacterString(UniversalTagNumber encodingType, ReadOnlySpan<char> str, Nullable<Asn1Tag> tag = default);

  /// <summary>Write the provided string using the specified encoding type using the specified tag corresponding to the encoding type.</summary>
  /// <param name="encodingType">One of the enumeration values representing the encoding to use.</param>
  /// <param name="value">The string to write.</param>
  /// <param name="tag">The tag to write, or `null` for the universal tag that is appropriate to the requested encoding type.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`encodingType` is not a restricted character string encoding type. -or- `encodingType` is a restricted character string encoding type that is not currently supported by this method.</exception>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteCharacterString(UniversalTagNumber encodingType, string value, Nullable<Asn1Tag> tag = default);

  /// <summary>Writes a single value that has already been encoded.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentException">`value` could not be read under the current encoding rules. -or- `value` has data beyond the end of the first value.</exception>
  public void WriteEncodedValue(ReadOnlySpan<byte> value);

  /// <summary>Write a non-[`System.FlagsAttribute`] enum value as an Enumerated with tag UNIVERSAL 10.</summary>
  /// <param name="value">The boxed enumeration value to write.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 10).</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method. -or- `value` is not a boxed enum value. -or- the unboxed type of `value` is declared [`System.FlagsAttribute`].</exception>
  public void WriteEnumeratedValue(Enum value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write a non-[`System.FlagsAttribute`] enum value as an Enumerated with tag UNIVERSAL 10.</summary>
  /// <param name="value">The boxed enumeration value to write.</param>
  /// <param name="tag">The tag to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method. -or- `TEnum` is not an enum. -or- `TEnum` is declared [`System.FlagsAttribute`].</exception>
  public void WriteEnumeratedValue<TEnum>(TEnum value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write the provided `System.DateTimeOffset` as a GeneralizedTime with a specified UNIVERSAL 24, optionally excluding the fractional seconds.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="omitFractionalSeconds">`true` to treat the fractional seconds in `value` as 0 even if a non-zero value is present.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 24).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteGeneralizedTime(DateTimeOffset value, bool omitFractionalSeconds = false, Nullable<Asn1Tag> tag = default);

  /// <summary>Write an Integer value with a specified tag.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 2).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteInteger(long value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write an Integer value with a specified tag.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 2).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteInteger(BigInteger value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write an Integer value with a specified tag.</summary>
  /// <param name="value">The integer value to write, in signed big-endian byte order.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 2).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.ArgumentException">The 9 most significant bits are all set. -or- The 9 most significant bits are all unset.</exception>
  public void WriteInteger(ReadOnlySpan<byte> value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write an Integer value with a specified tag.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 2).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteInteger(ulong value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write an Integer value with a specified tag.</summary>
  /// <param name="value">The integer value to write, in unsigned big-endian byte order.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 2).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.ArgumentException">The 9 most significant bits are all unset.</exception>
  public void WriteIntegerUnsigned(ReadOnlySpan<byte> value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write a bit array value as a NamedBitList with a specified tag.</summary>
  /// <param name="value">The bits to write</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 3).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void WriteNamedBitList(BitArray value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write a [`System.FlagsAttribute`] enum value as a NamedBitList with a specified tag.</summary>
  /// <param name="value">The boxed enumeration value to write</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 3).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method. -or- `value` is not a boxed enum value. -or- the unboxed type of `value` is not declared [`System.FlagsAttribute`].</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void WriteNamedBitList(Enum value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write a [`System.FlagsAttribute`] enum value as a NamedBitList with a specified tag.</summary>
  /// <param name="value">The enumeration value to write</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 3).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method. -or- `TEnum` is not an enum value. -or- `TEnum` is not declared [`System.FlagsAttribute`].</exception>
  public void WriteNamedBitList<TEnum>(TEnum value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write NULL with a specified tag.</summary>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 5).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteNull(Nullable<Asn1Tag> tag = default);

  /// <summary>Write an Object Identifier with a specified tag.</summary>
  /// <param name="oidValue">The object identifier to write.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 6).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method. -or- `oidValue` is not a valid dotted decimal object identifier.</exception>
  public void WriteObjectIdentifier(ReadOnlySpan<char> oidValue, Nullable<Asn1Tag> tag = default);

  /// <summary>Write an Object Identifier with a specified tag.</summary>
  /// <param name="oidValue">The object identifier to write.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 6).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method. -or- `oidValue` is not a valid dotted decimal object identifier.</exception>
  /// <exception cref="T:System.ArgumentNullException">`oidValue` is `null`.</exception>
  public void WriteObjectIdentifier(string oidValue, Nullable<Asn1Tag> tag = default);

  /// <summary>Write an Octet String value with a specified tag.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 4).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteOctetString(ReadOnlySpan<byte> value, Nullable<Asn1Tag> tag = default);

  /// <summary>Write the provided value as a UTCTime with a specified tag, provided the year is in the allowed range.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="twoDigitYearMax">The maximum valid year for `value`, after conversion to UTC. For the X.509 Time.utcTime range of 1950-2049, pass `2049`.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 23).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value`.`System.DateTimeOffset.Year` (after conversion to UTC) is not in the range (`twoDigitYearMax` - 100, `twoDigitYearMax`].</exception>
  public void WriteUtcTime(DateTimeOffset value, int twoDigitYearMax, Nullable<Asn1Tag> tag = default);

  /// <summary>Write the provided value as a UTCTime with a specified tag, accepting the two-digit year as valid in context.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="tag">The tag to write, or `null` for the default tag (Universal 23).</param>
  /// <exception cref="T:System.ArgumentException">`tag`.`System.Formats.Asn1.Asn1Tag.TagClass` is `System.Formats.Asn1.TagClass.Universal`, but `tag`.`System.Formats.Asn1.Asn1Tag.TagValue` is not correct for the method.</exception>
  public void WriteUtcTime(DateTimeOffset value, Nullable<Asn1Tag> tag = default);

  /// <summary>Represents a pushed ASN.1 scope.</summary>
  public struct Scope {

    /// <summary>Pops the ASN.1 scope.</summary>
    /// <exception cref="T:System.InvalidOperationException">A scope was pushed within this scope, but has yet to be popped.</exception>
    public void Dispose();
  }
}
