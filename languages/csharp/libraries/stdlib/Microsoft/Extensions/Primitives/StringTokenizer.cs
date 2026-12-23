using Microsoft.Extensions.Primitives;

/// <summary>Tokenizes a `System.String` into `Microsoft.Extensions.Primitives.StringSegment`.</summary>
public struct StringTokenizer {

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Primitives.StringTokenizer`.</summary>
  /// <param name="value">The `Microsoft.Extensions.Primitives.StringSegment` to tokenize.</param>
  /// <param name="separators">The characters to tokenize by.</param>
  public StringTokenizer(StringSegment value, char[] separators);

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Primitives.StringTokenizer`.</summary>
  /// <param name="value">The `System.String` to tokenize.</param>
  /// <param name="separators">The characters to tokenize by.</param>
  public StringTokenizer(string value, char[] separators);

  /// <summary>Initializes a new instance of `Microsoft.Extensions.Primitives.StringTokenizer.Enumerator`.</summary>
  /// <returns>An `Microsoft.Extensions.Primitives.StringTokenizer.Enumerator` based on the `Microsoft.Extensions.Primitives.StringTokenizer`'s value and separators.</returns>
  public Enumerator GetEnumerator();

  /// <summary>Enumerates the `System.String` tokens represented by `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  public struct Enumerator {

    /// <summary>Gets the current `Microsoft.Extensions.Primitives.StringSegment` from the `Microsoft.Extensions.Primitives.StringTokenizer`.</summary>
    public StringSegment Current { get; }

    /// <summary>Initializes an `Microsoft.Extensions.Primitives.StringTokenizer.Enumerator` using a `Microsoft.Extensions.Primitives.StringTokenizer`.</summary>
    /// <param name="tokenizer">A `Microsoft.Extensions.Primitives.StringTokenizer` that contains the value to enumerate and token separators.</param>
    public Enumerator(ref StringTokenizer tokenizer);

    /// <summary>Releases all resources used by the `Microsoft.Extensions.Primitives.StringTokenizer.Enumerator`.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next token in the `Microsoft.Extensions.Primitives.StringTokenizer`.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next token; `false` if the enumerator has passed the end of the `Microsoft.Extensions.Primitives.StringTokenizer`.</returns>
    public bool MoveNext();

    /// <summary>Resets the `Microsoft.Extensions.Primitives.StringTokenizer.Enumerator` to its initial state.</summary>
    public void Reset();
  }
}
