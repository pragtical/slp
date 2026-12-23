using System.Text.Unicode;

/// <summary>Use `Utf16` from `System.Text.Unicode.Utf16`.</summary>
public class Utf16 {

  /// <summary>Call `Utf16.IndexOfInvalidSubsequence(value)` to obtain a `int` value.</summary>
  public static int IndexOfInvalidSubsequence(ReadOnlySpan<char> value);

  /// <summary>Call `Utf16.IsValid(value)` to obtain a `bool` value.</summary>
  public static bool IsValid(ReadOnlySpan<char> value);
}
