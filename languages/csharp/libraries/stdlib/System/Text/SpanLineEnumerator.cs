using System.Text;

/// <summary>Enumerates the lines of a `System.ReadOnlySpan`.</summary>
public struct SpanLineEnumerator {

  /// <summary>Gets the line at the current position of the enumerator.</summary>
  /// <returns>The line at the current position of the enumerator.</returns>
  public ReadOnlySpan<char> Current { get; }

  /// <summary>Returns this instance as an enumerator.</summary>
  /// <returns>This instance as an enumerator.</returns>
  public SpanLineEnumerator GetEnumerator();

  /// <summary>Advances the enumerator to the next line of the span.</summary>
  /// <returns>`true` if the enumerator successfully advanced to the next line; `false` if the enumerator has advanced past the end of the span.</returns>
  public bool MoveNext();
}
