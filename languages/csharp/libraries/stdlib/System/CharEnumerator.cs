using System;

/// <summary>Supports iterating over a `System.String` object and reading its individual characters. This class cannot be inherited.</summary>
public class CharEnumerator {

  /// <summary>Gets the currently referenced character in the string enumerated by this `System.CharEnumerator` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The index is invalid; that is, it is before the first or after the last character of the enumerated string.</exception>
  /// <returns>The Unicode character currently referenced by this `System.CharEnumerator` object.</returns>
  public char Current { get; }

  /// <summary>Creates a copy of the current `System.CharEnumerator` object.</summary>
  /// <returns>An `System.Object` that is a copy of the current `System.CharEnumerator` object.</returns>
  public object Clone();

  /// <summary>Releases all resources used by the current instance of the `System.CharEnumerator` class.</summary>
  public void Dispose();

  /// <summary>Increments the internal index of the current `System.CharEnumerator` object to the next character of the enumerated string.</summary>
  /// <returns>`true` if the index is successfully incremented and within the enumerated string; otherwise, `false`.</returns>
  public bool MoveNext();

  /// <summary>Initializes the index to a position logically before the first character of the enumerated string.</summary>
  public void Reset();
}
