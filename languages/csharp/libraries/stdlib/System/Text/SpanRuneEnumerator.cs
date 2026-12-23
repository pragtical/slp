using System.Text;

/// <summary>Provides an enumerator for the `System.Text.Rune` values represented by a span containing UTF-16 text.</summary>
public struct SpanRuneEnumerator {

  /// <summary>Gets the `System.Text.Rune` at the current position of the enumerator.</summary>
  /// <returns>The `System.Text.Rune` at the current position of the enumerator.</returns>
  public Rune Current { get; }

  /// <summary>Returns the current enumerator instance.</summary>
  /// <returns>The current enumerator instance.</returns>
  public SpanRuneEnumerator GetEnumerator();

  /// <summary>Advances the enumerator to the next `System.Text.Rune` of the span.</summary>
  /// <returns>`true` if the enumerator successfully advanced to the next item; `false` if the end of the span has been reached.</returns>
  public bool MoveNext();
}
