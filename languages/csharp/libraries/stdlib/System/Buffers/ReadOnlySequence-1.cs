using System.Buffers;

/// <summary>Represents a sequence that can read a sequential series of `T`.</summary>
public struct ReadOnlySequence<T> {

  /// <summary>Returns an empty `System.Buffers.ReadOnlySequence`.</summary>
  public static ReadOnlySequence<T> Empty;

  /// <summary>Gets the position at the end of the `System.Buffers.ReadOnlySequence`.</summary>
  public SequencePosition End { get; }

  /// <summary>Gets the `System.ReadOnlyMemory` from the first segment.</summary>
  public ReadOnlyMemory<T> First { get; }

  /// <summary>Gets the `System.ReadOnlySpan` from the first segment.</summary>
  public ReadOnlySpan<T> FirstSpan { get; }

  /// <summary>Gets a value that indicates whether the `System.Buffers.ReadOnlySequence` is empty.</summary>
  /// <returns>`true` if the read-only sequence is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets a value that indicates whether the `System.Buffers.ReadOnlySequence` contains a single `System.ReadOnlyMemory` segment.</summary>
  /// <returns>`true` if the read-only sequence consists of a single memory segment; otherwise, `false`.</returns>
  public bool IsSingleSegment { get; }

  /// <summary>Gets the length of the `System.Buffers.ReadOnlySequence`.</summary>
  /// <returns>The length of the read-only sequence.</returns>
  public long Length { get; }

  /// <summary>Gets the position to the start of the `System.Buffers.ReadOnlySequence`.</summary>
  public SequencePosition Start { get; }

  /// <summary>Creates an instance of a `System.Buffers.ReadOnlySequence` from a linked memory list represented by start and end segments and the corresponding indexes in them.</summary>
  /// <param name="startSegment">The initial node of the linked memory list.</param>
  /// <param name="startIndex">The position to the start of the sequence inside `startSegment`.</param>
  /// <param name="endSegment">The final node of the linked memory list.</param>
  /// <param name="endIndex">The position to the end of the sequence inside `endSegment`.</param>
  /// <exception cref="T:System.ArgumentNullException">`startSegment` or `endSegment` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The running index of `startSegment` is greater than the running index of `endSegment`, even though `startSegment` is different to `endSegment`. -or- `startSegment` is equal to `endSegment` but `endIndex` is smaller than `startIndex`. -or- `startIndex` is greater than the length of the underlying memory block of `startSegment`.</exception>
  public ReadOnlySequence(ReadOnlySequenceSegment<T> startSegment, int startIndex, ReadOnlySequenceSegment<T> endSegment, int endIndex);

  /// <summary>Creates an instance of `System.Buffers.ReadOnlySequence` from a `System.ReadOnlyMemory`.</summary>
  /// <param name="memory">A read-only block of memory of elements of type `T`.</param>
  public ReadOnlySequence(ReadOnlyMemory<T> memory);

  /// <summary>Creates an instance of `System.Buffers.ReadOnlySequence` from the `array`.</summary>
  /// <param name="array">The array from which to create a read-only sequence.</param>
  public ReadOnlySequence(T[] array);

  /// <summary>Creates an instance of a `System.Buffers.ReadOnlySequence` from a section of an array.</summary>
  /// <param name="array">The array from which to create the read-only sequence.</param>
  /// <param name="start">The zero-based index of the first element in the array to include in the read-only sequence.</param>
  /// <param name="length">The number of elements to include in the read-only sequence.</param>
  public ReadOnlySequence(T[] array, int start, int length);

  /// <summary>Returns an enumerator over the `System.Buffers.ReadOnlySequence`.</summary>
  /// <returns>Returns an enumerator over the `System.Buffers.ReadOnlySequence`.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Returns the offset of a `position` within this sequence.</summary>
  /// <param name="position">The `System.SequencePosition` of which to get the offset.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The position is out of range.</exception>
  /// <returns>The offset in the sequence.</returns>
  public long GetOffset(SequencePosition position);

  /// <summary>Returns a new `System.SequencePosition` at an `offset` from the start of the sequence.</summary>
  /// <param name="offset">The offset from the start of the sequence.</param>
  /// <returns>An object representing the sequence position that starts at the specified `offset` from the start of the sequence.</returns>
  public SequencePosition GetPosition(long offset);

  /// <summary>Returns a new `System.SequencePosition` starting at the specified offset from the `origin` position.</summary>
  /// <param name="offset">The offset from the specified `origin` sequence position.</param>
  /// <param name="origin">A sequence position representing the point from which to initiate the offset.</param>
  /// <returns>An object representing the sequence position that starts at the `offset` position of the specified `origin` position object.</returns>
  public SequencePosition GetPosition(long offset, SequencePosition origin);

  /// <summary>Forms a slice out of the current `System.Buffers.ReadOnlySequence`, beginning at `start`, with `length` items.</summary>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <param name="length">The length of the slice.</param>
  /// <returns>A slice that consists of `length` elements from the current instance starting at index `start`.</returns>
  public ReadOnlySequence<T> Slice(int start, int length);

  /// <summary>Forms a slice out of the current `System.Buffers.ReadOnlySequence`, beginning at `start` and ending at `end` (exclusive).</summary>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <param name="end">The end (exclusive) `System.SequencePosition` of the slice.</param>
  /// <returns>A slice that consists of items from the `start` index to, but not including, the `end` sequence position in the current read-only sequence.</returns>
  public ReadOnlySequence<T> Slice(int start, SequencePosition end);

  /// <summary>Forms a slice out of the current `System.Buffers.ReadOnlySequence`, beginning at a specified index and continuing to the end of the read-only sequence.</summary>
  /// <param name="start">The start index at which to begin this slice.</param>
  /// <returns>A slice starting at index `start` and continuing to the end of the current read-only sequence.</returns>
  public ReadOnlySequence<T> Slice(long start);

  /// <summary>Forms a slice out of the given `System.Buffers.ReadOnlySequence`, beginning at `start`, with `length` items.</summary>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <param name="length">The length of the slice.</param>
  /// <returns>A slice that consists of `length` elements from the current instance starting at index `start`.</returns>
  public ReadOnlySequence<T> Slice(long start, long length);

  /// <summary>Forms a slice out of the current `System.Buffers.ReadOnlySequence`, beginning at `start` and ending at `end` (exclusive).</summary>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <param name="end">The end (exclusive) of the slice.</param>
  /// <returns>A slice that consists of items from the `start` index to, but not including, the `end` sequence position in the current read-only sequence.</returns>
  public ReadOnlySequence<T> Slice(long start, SequencePosition end);

  /// <summary>Forms a slice out of the current `System.Buffers.ReadOnlySequence`, beginning at a specified sequence position and continuing to the end of the read-only sequence.</summary>
  /// <param name="start">The starting (inclusive) `System.SequencePosition` at which to begin this slice.</param>
  /// <returns>A slice starting at sequence position `start` and continuing to the end of the current read-only sequence.</returns>
  public ReadOnlySequence<T> Slice(SequencePosition start);

  /// <summary>Forms a slice out of the current `System.Buffers.ReadOnlySequence`, beginning at `start`, with `length` items.</summary>
  /// <param name="start">The starting (inclusive) `System.SequencePosition` at which to begin this slice.</param>
  /// <param name="length">The length of the slice.</param>
  /// <returns>A slice that consists of `length` elements from the current instance starting at sequence position `start`.</returns>
  public ReadOnlySequence<T> Slice(SequencePosition start, int length);

  /// <summary>Forms a slice out of the current `System.Buffers.ReadOnlySequence`, beginning at `start`, with `length` items.</summary>
  /// <param name="start">The starting (inclusive) `System.SequencePosition` at which to begin this slice.</param>
  /// <param name="length">The length of the slice.</param>
  /// <returns>A slice that consists of `length` elements from the current instance starting at sequence position `start`.</returns>
  public ReadOnlySequence<T> Slice(SequencePosition start, long length);

  /// <summary>Forms a slice out of the current `System.Buffers.ReadOnlySequence`, beginning at `start` and ending at `end` (exclusive).</summary>
  /// <param name="start">The starting (inclusive) `System.SequencePosition` at which to begin this slice.</param>
  /// <param name="end">The ending (exclusive) `System.SequencePosition` of the slice.</param>
  /// <returns>A slice that consists of items from the `start` sequence position to, but not including, the `end` sequence position in the current read-only sequence.</returns>
  public ReadOnlySequence<T> Slice(SequencePosition start, SequencePosition end);

  /// <summary>Returns a string that represents the current sequence.</summary>
  /// <returns>A string that represents the current sequence.</returns>
  public string ToString();

  /// <summary>Tries to retrieve the next segment after `position` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="position">The current sequence position.</param>
  /// <param name="memory">A read-only memory span that contains the next segment after `position`.</param>
  /// <param name="advance">`true` if `position` should advance to the beginning of the next segment; otherwise, `false`.</param>
  /// <returns>Returns `true` if the method returned the next segment, or `false` if the end of the read-only sequence was reached.</returns>
  public bool TryGet(ref SequencePosition position, out ReadOnlyMemory<T> memory, bool advance = true);

  /// <summary>Represents an enumerator over a `System.Buffers.ReadOnlySequence`.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the current `System.ReadOnlyMemory`.</summary>
    /// <returns>The current `System.ReadOnlyMemory`.</returns>
    public ReadOnlyMemory<T> Current { get; }

    /// <summary>Initializes the enumerator.</summary>
    /// <param name="sequence">The `System.Buffers.ReadOnlySequence` to enumerate.</param>
    public Enumerator(in ReadOnlySequence<T> sequence);

    /// <summary>Moves to the next `System.ReadOnlyMemory` in the `System.Buffers.ReadOnlySequence`.</summary>
    /// <returns>`true` if the enumerator successfully advanced to the next item; `false` if the end of the sequence has been reached.</returns>
    public bool MoveNext();
  }
}
