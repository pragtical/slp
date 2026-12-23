using System.Buffers;

/// <summary>Represents a linked list of `System.ReadOnlyMemory` nodes.</summary>
public class ReadOnlySequenceSegment<T> {

  /// <summary>Gets or sets a `System.ReadOnlyMemory` value for the current node.</summary>
  /// <returns>A `System.ReadOnlyMemory` value for the current node.</returns>
  public ReadOnlyMemory<T> Memory { get; }

  /// <summary>Gets or sets the next node.</summary>
  /// <returns>The next node.</returns>
  public ReadOnlySequenceSegment<T> Next { get; }

  /// <summary>Gets or sets the sum of node lengths before the current node.</summary>
  /// <returns>The sum of node lengths before the current node.</returns>
  public long RunningIndex { get; }
}
