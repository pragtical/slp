using System.Globalization;

/// <summary>Enumerates the text elements of a string.</summary>
public class TextElementEnumerator {

  /// <summary>Gets the current text element in the string.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator is positioned before the first text element of the string or after the last text element.</exception>
  /// <returns>An object containing the current text element in the string.</returns>
  public object Current { get; }

  /// <summary>Gets the index of the text element that the enumerator is currently positioned over.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator is positioned before the first text element of the string or after the last text element.</exception>
  /// <returns>The index of the text element that the enumerator is currently positioned over.</returns>
  public int ElementIndex { get; }

  /// <summary>Gets the current text element in the string.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator is positioned before the first text element of the string or after the last text element.</exception>
  /// <returns>A new string containing the current text element in the string being read.</returns>
  public string GetTextElement();

  /// <summary>Advances the enumerator to the next text element of the string.</summary>
  /// <returns>`true` if the enumerator was successfully advanced to the next text element; `false` if the enumerator has passed the end of the string.</returns>
  public bool MoveNext();

  /// <summary>Sets the enumerator to its initial position, which is before the first text element in the string.</summary>
  public void Reset();
}
