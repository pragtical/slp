using System.Buffers;

/// <summary>Provides methods for reading binary and text data out of a `System.Buffers.ReadOnlySequence` with a focus on performance and minimal or zero heap allocations.</summary>
public struct SequenceReader<T> {

  /// <summary>Gets the total number of `T` values processed by the reader.</summary>
  /// <returns>The total number of values processed by the reader.</returns>
  public long Consumed { get; }

  /// <summary>Gets a `System.Span` that contains the current segment in the `System.Buffers.SequenceReader.Sequence`.</summary>
  /// <returns>A span that contains the current segment in the sequence.</returns>
  public ReadOnlySpan<T> CurrentSpan { get; }

  /// <summary>Gets the index in the `System.Buffers.SequenceReader.CurrentSpan`.</summary>
  /// <returns>The index in the `System.Buffers.SequenceReader.CurrentSpan`.</returns>
  public int CurrentSpanIndex { get; }

  /// <summary>Gets a value that indicates whether there is no more data in the `System.Buffers.SequenceReader.Sequence`.</summary>
  /// <returns>`true` when there is no more data in the `System.Buffers.SequenceReader.Sequence`; otherwise, `false`.</returns>
  public bool End { get; }

  /// <summary>Gets the count of items in the reader's `System.Buffers.SequenceReader.Sequence`.</summary>
  /// <returns>The count of items in the reader's `System.Buffers.SequenceReader.Sequence`.</returns>
  public long Length { get; }

  /// <summary>Gets the current position in the `System.Buffers.SequenceReader.Sequence`.</summary>
  /// <returns>The current position in the `System.Buffers.SequenceReader.Sequence`.</returns>
  public SequencePosition Position { get; }

  /// <summary>Gets the remaining items in the reader's `System.Buffers.SequenceReader.Sequence`.</summary>
  /// <returns>The remaining items in the reader's `System.Buffers.SequenceReader.Sequence`</returns>
  public long Remaining { get; }

  /// <summary>Gets the underlying `System.Buffers.ReadOnlySequence` for the reader.</summary>
  /// <returns>The underlying read-only sequence for the reader.</returns>
  public ReadOnlySequence<T> Sequence { get; }

  /// <summary>Gets the unread portion of the `System.Buffers.SequenceReader.Sequence`.</summary>
  /// <returns>The unread portion of the `System.Buffers.SequenceReader.Sequence`.</returns>
  public ReadOnlySequence<T> UnreadSequence { get; }

  /// <summary>Gets the unread portion of the `System.Buffers.SequenceReader.CurrentSpan`.</summary>
  /// <returns>The unread portion of the `System.Buffers.SequenceReader.CurrentSpan`.</returns>
  public ReadOnlySpan<T> UnreadSpan { get; }

  /// <summary>Creates a `System.Buffers.SequenceReader` over a given `System.Buffers.ReadOnlySequence`.</summary>
  /// <param name="sequence">The read-only sequence over which to create the `System.Buffers.SequenceReader`.</param>
  public SequenceReader(ReadOnlySequence<T> sequence);

  /// <summary>Moves the reader ahead a specified number of items.</summary>
  /// <param name="count">The number of items to advance.</param>
  public void Advance(long count);

  /// <summary>Advances past consecutive instances of the given `value`.</summary>
  /// <param name="value">The value past which the reader is to advance.</param>
  /// <returns>The number of positions the reader has advanced.</returns>
  public long AdvancePast(T value);

  /// <summary>Skips consecutive instances of any of the specified `values`.</summary>
  /// <param name="values">The values to be skipped.</param>
  /// <returns>The number of positions the reader has advanced.</returns>
  public long AdvancePastAny(ReadOnlySpan<T> values);

  /// <summary>Advances past consecutive instances of either of two specified values.</summary>
  /// <param name="value0">The first value to skip.</param>
  /// <param name="value1">The second value to skip.</param>
  /// <returns>The number of positions the reader has advanced.</returns>
  public long AdvancePastAny(T value0, T value1);

  /// <summary>Advances past consecutive instances of any of three specified values.</summary>
  /// <param name="value0">The first value to skip.</param>
  /// <param name="value1">The second value to skip.</param>
  /// <param name="value2">The third value to skip.</param>
  /// <returns>The number of positions the reader has advanced.</returns>
  public long AdvancePastAny(T value0, T value1, T value2);

  /// <summary>Advances past consecutive instances of any of four specified values.</summary>
  /// <param name="value0">The first value to skip.</param>
  /// <param name="value1">The second value to skip.</param>
  /// <param name="value2">The third value to skip.</param>
  /// <param name="value3">The fourth value to skip.</param>
  /// <returns>The number of positions the reader has advanced.</returns>
  public long AdvancePastAny(T value0, T value1, T value2, T value3);

  /// <summary>Moves the reader to the end of the sequence.</summary>
  public void AdvanceToEnd();

  /// <summary>Checks whether the values specified in a read-only span are next in the sequence.</summary>
  /// <param name="next">The span to compare the next items to.</param>
  /// <param name="advancePast">`true` to move past the `next` values if they are found; otherwise, `false`.</param>
  /// <returns>`true` if the values are next in sequence; otherwise, `false`.</returns>
  public bool IsNext(ReadOnlySpan<T> next, bool advancePast = false);

  /// <summary>Checks whether a specified value is next in the sequence.</summary>
  /// <param name="next">The value to compare the next items to.</param>
  /// <param name="advancePast">`true` to move past the `next` values if they are found; otherwise, `false`.</param>
  /// <returns>`true` if the values are next in sequence; otherwise, `false`.</returns>
  public bool IsNext(T next, bool advancePast = false);

  /// <summary>Moves the reader back the specified number of items.</summary>
  /// <param name="count">The number of items.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is negative or greater than `System.Buffers.SequenceReader.Consumed`.</exception>
  public void Rewind(long count);

  /// <summary>Searches for a specified delimiter and optionally advances past it if it is found.</summary>
  /// <param name="delimiter">The delimiter to search for.</param>
  /// <param name="advancePastDelimiter">`true` to move past the `delimiter` if it is found; otherwise, `false`.</param>
  /// <returns>`true` if the given `delimiter` was found; otherwise, `false`.</returns>
  public bool TryAdvanceTo(T delimiter, bool advancePastDelimiter = true);

  /// <summary>Searches for any of a number of specified delimiters and optionally advances past the first one to be found.</summary>
  /// <param name="delimiters">The delimiters to search for.</param>
  /// <param name="advancePastDelimiter">`true` to move past the first instance of any of the given `delimiters`; `false` to not move past the delimiter.</param>
  /// <returns>`true` if any of the given `delimiters` was found; otherwise, `false`.</returns>
  public bool TryAdvanceToAny(ReadOnlySpan<T> delimiters, bool advancePastDelimiter = true);

  /// <summary>Copies data from the current position to the given destination span if there is enough data to fill it.</summary>
  /// <param name="destination">Destination span to copy to.</param>
  /// <returns>`true` if there is enough data to completely fill the `destination` span; otherwise, `false`.</returns>
  public bool TryCopyTo(Span<T> destination);

  /// <summary>Peeks at the next value without advancing the reader.</summary>
  /// <param name="value">The next value, or the default value if at the end of the reader.</param>
  /// <returns>`true` if the reader is not at its end and the peek operation succeeded; `false` if at the end of the reader.</returns>
  public bool TryPeek(out T value);

  /// <summary>Peeks at the next value at the specified offset without advancing the reader.</summary>
  /// <param name="offset">The offset from current position.</param>
  /// <param name="value">The next value, or the default value if at the end of the reader.</param>
  /// <returns>`true` if the reader is not at its end and the peek operation succeeded; `false` if at the end of the reader.</returns>
  public bool TryPeek(long offset, out T value);

  /// <summary>Reads the next value and advance the reader.</summary>
  /// <param name="value">The next value, or the default value if at the end of the reader.</param>
  /// <returns>`true` if the reader is not at its end and the read operation succeeded; `false` if at the end of the reader.</returns>
  public bool TryRead(out T value);

  /// <summary>Tries to read data until the entire delimiter specified as a read-only span matches.</summary>
  /// <param name="sequence">When the method returns, contains the data read, if any.</param>
  /// <param name="delimiter">A read-only span that contains one or more delimiters.</param>
  /// <param name="advancePastDelimiter">`true` to move past the `delimiter` if found; otherwise, `false`.</param>
  /// <returns>`true` if the `delimiter` was found; otherwise, `false`.</returns>
  public bool TryReadTo(out ReadOnlySequence<T> sequence, ReadOnlySpan<T> delimiter, bool advancePastDelimiter = true);

  /// <summary>Tries to read everything up to the given `delimiter`.</summary>
  /// <param name="sequence">When the method returns, contains the data read, if any.</param>
  /// <param name="delimiter">The delimiter to look for.</param>
  /// <param name="advancePastDelimiter">`true` to move past the `delimiter` if found; otherwise, `false`.</param>
  /// <returns>`true` if the `delimiter` was found; otherwise, `false`.</returns>
  public bool TryReadTo(out ReadOnlySequence<T> sequence, T delimiter, bool advancePastDelimiter = true);

  /// <summary>Tries to read everything up to the given `delimiter`, ignoring delimiters that are preceded by `delimiterEscape`.</summary>
  /// <param name="sequence">When the method returns, contains the data read, if any.</param>
  /// <param name="delimiter">The delimiter to look for.</param>
  /// <param name="delimiterEscape">A value that indicates that an immediately following `delimiter` is to be skipped.</param>
  /// <param name="advancePastDelimiter">`true` to move past the `delimiter` if found; otherwise, `false`.</param>
  /// <returns>`true` if the `delimiter` was found; otherwise, `false`.</returns>
  public bool TryReadTo(out ReadOnlySequence<T> sequence, T delimiter, T delimiterEscape, bool advancePastDelimiter = true);

  /// <summary>Try to read everything up to the given `delimiter`.</summary>
  /// <param name="sequence">The read data, if any.</param>
  /// <param name="delimiter">The delimiter to look for.</param>
  /// <param name="advancePastDelimiter">`true` to move past the `delimiter` if found.</param>
  /// <param name="span">The read data, if any.</param>
  /// <returns>`true` if the `delimiter` was found; otherwise, `false`.</returns>
  public bool TryReadTo(out ReadOnlySpan<T> span, ReadOnlySpan<T> delimiter, bool advancePastDelimiter = true);

  /// <summary>Tries to read everything up to the given `delimiter`.</summary>
  /// <param name="span">When the method returns, contains the data read, if any.</param>
  /// <param name="delimiter">The delimiter to look for.</param>
  /// <param name="advancePastDelimiter">`true` to move past the `delimiter` if found; otherwise, `false`.</param>
  /// <returns>`true` if the `delimiter` was found; otherwise, `false`.</returns>
  public bool TryReadTo(out ReadOnlySpan<T> span, T delimiter, bool advancePastDelimiter = true);

  /// <summary>Tries to read everything up to the given `delimiter`, ignoring delimiters that are preceded by `delimiterEscape`.</summary>
  /// <param name="span">When the method returns, contains the data read, if any.</param>
  /// <param name="delimiter">The delimiter to look for.</param>
  /// <param name="delimiterEscape">A value that indicates that an immediately following `delimiter` is to be skipped.</param>
  /// <param name="advancePastDelimiter">`true` to move past the `delimiter` if found; otherwise, `false`.</param>
  /// <returns>`true` if the `delimiter` was found; otherwise, `false`.</returns>
  public bool TryReadTo(out ReadOnlySpan<T> span, T delimiter, T delimiterEscape, bool advancePastDelimiter = true);

  /// <summary>Tries to read everything up to any of the specified `delimiters`.</summary>
  /// <param name="sequence">When the method returns, contains the data read, if any.</param>
  /// <param name="delimiters">The delimiters to look for.</param>
  /// <param name="advancePastDelimiter">`true` to move past the first found instance of any of the given `delimiters`; otherwise, `false`.</param>
  /// <returns>`true` if any of the `delimiters` were found; otherwise, `false`.</returns>
  public bool TryReadToAny(out ReadOnlySequence<T> sequence, ReadOnlySpan<T> delimiters, bool advancePastDelimiter = true);

  /// <summary>Tries to read everything up to any of the specified `delimiters`.</summary>
  /// <param name="span">When the method returns, contains the data read, if any.</param>
  /// <param name="delimiters">The delimiters to look for.</param>
  /// <param name="advancePastDelimiter">`true` to move past the first found instance of any of the given `delimiters`; otherwise, `false`.</param>
  /// <returns>`true` if any of the `delimiters` were found; otherwise, `false`.</returns>
  public bool TryReadToAny(out ReadOnlySpan<T> span, ReadOnlySpan<T> delimiters, bool advancePastDelimiter = true);

  /// <summary>Attempts to read exactly `count` values from the current sequence.</summary>
  /// <param name="count">The number of values to read.</param>
  /// <param name="sequence">When this method returns, contains the read data, if `count` items were successfully read.</param>
  /// <returns>`true` if there are `count` or more remaining items in the current sequence.</returns>
  public bool TryReadExact(int count, out ReadOnlySequence<T> sequence);
}
