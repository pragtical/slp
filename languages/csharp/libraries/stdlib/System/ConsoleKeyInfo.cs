using System;

/// <summary>Describes the console key that was pressed, including the character represented by the console key and the state of the SHIFT, ALT, and CTRL modifier keys.</summary>
public struct ConsoleKeyInfo {

  /// <summary>Gets the console key represented by the current `System.ConsoleKeyInfo` object.</summary>
  /// <returns>A value that identifies the console key that was pressed.</returns>
  public ConsoleKey Key { get; }

  /// <summary>Gets the Unicode character represented by the current `System.ConsoleKeyInfo` object.</summary>
  /// <returns>An object that corresponds to the console key represented by the current `System.ConsoleKeyInfo` object.</returns>
  public char KeyChar { get; }

  /// <summary>Gets a bitwise combination of `System.ConsoleModifiers` values that specifies one or more modifier keys pressed simultaneously with the console key.</summary>
  /// <returns>A bitwise combination of the enumeration values. There is no default value.</returns>
  public ConsoleModifiers Modifiers { get; }

  /// <summary>Initializes a new instance of the `System.ConsoleKeyInfo` structure using the specified character, console key, and modifier keys.</summary>
  /// <param name="keyChar">The Unicode character that corresponds to the `key` parameter.</param>
  /// <param name="key">The console key that corresponds to the `keyChar` parameter.</param>
  /// <param name="shift">`true` to indicate that a SHIFT key was pressed; otherwise, `false`.</param>
  /// <param name="alt">`true` to indicate that an ALT key was pressed; otherwise, `false`.</param>
  /// <param name="control">`true` to indicate that a CTRL key was pressed; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The numeric value of the `key` parameter is less than 0 or greater than 255.</exception>
  public ConsoleKeyInfo(char keyChar, ConsoleKey key, bool shift, bool alt, bool control);

  /// <summary>Gets a value indicating whether the specified `System.ConsoleKeyInfo` object is equal to the current `System.ConsoleKeyInfo` object.</summary>
  /// <param name="obj">An object to compare to the current `System.ConsoleKeyInfo` object.</param>
  /// <returns>`true` if `obj` is equal to the current `System.ConsoleKeyInfo` object; otherwise, `false`.</returns>
  public bool Equals(ConsoleKeyInfo obj);

  /// <summary>Gets a value indicating whether the specified object is equal to the current `System.ConsoleKeyInfo` object.</summary>
  /// <param name="value">An object to compare to the current `System.ConsoleKeyInfo` object.</param>
  /// <returns>`true` if `value` is a `System.ConsoleKeyInfo` object and is equal to the current `System.ConsoleKeyInfo` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for the current `System.ConsoleKeyInfo` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
