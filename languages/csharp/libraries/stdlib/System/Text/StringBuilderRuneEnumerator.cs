using System.Text;

/// <summary>Use `StringBuilderRuneEnumerator` from `System.Text.StringBuilderRuneEnumerator`.</summary>
public struct StringBuilderRuneEnumerator {

  /// <summary>Access the `Rune` property `StringBuilderRuneEnumerator.Current`.</summary>
  public Rune Current { get; }

  /// <summary>Call `GetEnumerator()` to obtain a `StringBuilderRuneEnumerator` value.</summary>
  public StringBuilderRuneEnumerator GetEnumerator();

  /// <summary>Call `MoveNext()` to obtain a `bool` value.</summary>
  public bool MoveNext();
}
