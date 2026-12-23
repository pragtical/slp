using System.Text;

/// <summary>Use `RunePosition` from `System.Text.RunePosition`.</summary>
public struct RunePosition {

  /// <summary>Access the `Rune` property `RunePosition.Rune`.</summary>
  public Rune Rune { get; }

  /// <summary>Access the `int` property `RunePosition.StartIndex`.</summary>
  public int StartIndex { get; }

  /// <summary>Access the `int` property `RunePosition.Length`.</summary>
  public int Length { get; }

  /// <summary>Access the `bool` property `RunePosition.WasReplaced`.</summary>
  public bool WasReplaced { get; }

  /// <summary>Call `RunePosition.EnumerateUtf16(span)` to obtain a `Utf16Enumerator` value.</summary>
  public static Utf16Enumerator EnumerateUtf16(ReadOnlySpan<char> span);

  /// <summary>Call `RunePosition.EnumerateUtf8(span)` to obtain a `Utf8Enumerator` value.</summary>
  public static Utf8Enumerator EnumerateUtf8(ReadOnlySpan<byte> span);

  /// <summary>Call `new RunePosition(rune, startIndex, length, wasReplaced)`.</summary>
  public RunePosition(Rune rune, int startIndex, int length, bool wasReplaced);

  /// <summary>Call `Equals(other)` to obtain a `bool` value.</summary>
  public bool Equals(RunePosition other);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `Deconstruct(rune, startIndex)`.</summary>
  public void Deconstruct(out Rune rune, out int startIndex);

  /// <summary>Call `Deconstruct(rune, startIndex, length)`.</summary>
  public void Deconstruct(out Rune rune, out int startIndex, out int length);

  /// <summary>Use `Utf16Enumerator` from `System.Text.RunePosition.Utf16Enumerator`.</summary>
  public struct Utf16Enumerator {

    /// <summary>Access the `RunePosition` property `Utf16Enumerator.Current`.</summary>
    public RunePosition Current { get; }

    /// <summary>Call `GetEnumerator()` to obtain a `Utf16Enumerator` value.</summary>
    public Utf16Enumerator GetEnumerator();

    /// <summary>Call `MoveNext()` to obtain a `bool` value.</summary>
    public bool MoveNext();

    /// <summary>Call `Reset()`.</summary>
    public void Reset();
  }

  /// <summary>Use `Utf8Enumerator` from `System.Text.RunePosition.Utf8Enumerator`.</summary>
  public struct Utf8Enumerator {

    /// <summary>Access the `RunePosition` property `Utf8Enumerator.Current`.</summary>
    public RunePosition Current { get; }

    /// <summary>Call `GetEnumerator()` to obtain a `Utf8Enumerator` value.</summary>
    public Utf8Enumerator GetEnumerator();

    /// <summary>Call `MoveNext()` to obtain a `bool` value.</summary>
    public bool MoveNext();

    /// <summary>Call `Reset()`.</summary>
    public void Reset();
  }
}
