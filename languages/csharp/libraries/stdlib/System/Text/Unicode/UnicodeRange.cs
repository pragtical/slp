using System.Text.Unicode;

/// <summary>Represents a contiguous range of Unicode code points.</summary>
public class UnicodeRange {

  /// <summary>Gets the first code point in the range represented by this `System.Text.Unicode.UnicodeRange` instance.</summary>
  /// <returns>The first code point in the range.</returns>
  public int FirstCodePoint { get; }

  /// <summary>Gets the number of code points in the range represented by this `System.Text.Unicode.UnicodeRange` instance.</summary>
  /// <returns>The number of code points in the range.</returns>
  public int Length { get; }

  /// <summary>Creates a new `System.Text.Unicode.UnicodeRange` that includes a specified number of characters starting at a specified Unicode code point.</summary>
  /// <param name="firstCodePoint">The first code point in the range.</param>
  /// <param name="length">The number of code points in the range.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`firstCodePoint` is less than zero or greater than 0xFFFF. -or- `length` is less than zero. -or- `firstCodePoint` plus `length` is greater than 0xFFFF.</exception>
  public UnicodeRange(int firstCodePoint, int length);

  /// <summary>Creates a new `System.Text.Unicode.UnicodeRange` instance from a span of characters.</summary>
  /// <param name="firstCharacter">The first character in the range.</param>
  /// <param name="lastCharacter">The last character in the range.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastCharacter` precedes `firstCharacter`.</exception>
  /// <returns>A range that includes all characters between `firstCharacter` and `lastCharacter`.</returns>
  public static UnicodeRange Create(char firstCharacter, char lastCharacter);
}
