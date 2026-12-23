using System.Buffers;

/// <summary>Provides extension methods for `System.Buffers.ReadOnlySequence`.</summary>
public class BuffersExtensions {

  /// <summary>Call `BuffersExtensions.CopyTo(source, destination)`.</summary>
  public static void CopyTo<T>(in ReadOnlySequence<T> source, Span<T> destination);

  /// <summary>Call `BuffersExtensions.PositionOf(source, value)` to obtain a `Nullable&lt;SequencePosition&gt;` value.</summary>
  public static Nullable<SequencePosition> PositionOf<T>(in ReadOnlySequence<T> source, T value);

  /// <summary>Call `BuffersExtensions.ToArray(sequence)` to obtain a `T[]` value.</summary>
  public static T[] ToArray<T>(in ReadOnlySequence<T> sequence);

  /// <summary>Writes the contents of `value` to `writer`.</summary>
  /// <param name="writer">The buffer writer to which to write `value`.</param>
  /// <param name="value">The read-only span to be written to `writer`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`writer` is shorter than `value`.</exception>
  public static void Write<T>(IBufferWriter<T> writer, ReadOnlySpan<T> value);
}
