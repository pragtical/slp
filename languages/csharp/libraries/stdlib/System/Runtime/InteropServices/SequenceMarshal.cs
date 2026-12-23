using System.Runtime.InteropServices;

/// <summary>Provides a collection of methods for interoperating with `System.Buffers.ReadOnlySequence`.</summary>
public class SequenceMarshal {

  /// <summary>Gets an array segment from the underlying read-only sequence.</summary>
  /// <param name="sequence">The read-only sequence from which the array segment will be retrieved.</param>
  /// <param name="segment">The returned array segment.</param>
  /// <returns>`true` if it's possible to retrieve the array segment; otherwise, `false` and a default array segment is returned.</returns>
  public static bool TryGetArray<T>(ReadOnlySequence<T> sequence, out ArraySegment<T> segment);

  /// <summary>Attempts to retrieve a read-only memory from the specified read-only sequence.</summary>
  /// <param name="sequence">The read-only sequence from which the memory will be retrieved.</param>
  /// <param name="memory">The returned read-only memory of type T.</param>
  /// <returns>`true` if the read-only memory can be retrieved; otherwise, `false`.</returns>
  public static bool TryGetReadOnlyMemory<T>(ReadOnlySequence<T> sequence, out ReadOnlyMemory<T> memory);

  /// <summary>Attempts to retrieve a read-only sequence segment from the specified read-only sequence.</summary>
  /// <param name="sequence">The read-only sequence from which the read-only sequence segment will be retrieved.</param>
  /// <param name="startSegment">The beginning read-only sequence segment.</param>
  /// <param name="startIndex">The initial position.</param>
  /// <param name="endSegment">The ending read-only sequence segment.</param>
  /// <param name="endIndex">The final position.</param>
  /// <returns>`true` if the read-only sequence segment can be retrieved; otherwise, `false`.</returns>
  public static bool TryGetReadOnlySequenceSegment<T>(ReadOnlySequence<T> sequence, out ReadOnlySequenceSegment<T> startSegment, out int startIndex, out ReadOnlySequenceSegment<T> endSegment, out int endIndex);

  /// <summary>Attempts to read the specified type out of the buffer. It's dangerous to use this method with arbitrary structs - see remarks for more information.</summary>
  /// <param name="reader">A reference to the sequence reader.</param>
  /// <param name="value">The returned value if the read was successful. `value` will be `default` if failed (due to lack of space).</param>
  /// <returns>`true` if the read attempt was successful, `false` otherwise.</returns>
  public static bool TryRead<T>(ref SequenceReader<byte> reader, out T value);
}
