using System.Text;

/// <summary>Provides helper methods for working with ASCII-encoded text as bytes or characters.</summary>
public class Ascii {

  /// <summary>Determines whether the provided buffers contain equal ASCII characters.</summary>
  /// <param name="left">The buffer to compare with `right`.</param>
  /// <param name="right">The buffer to compare with `left`.</param>
  /// <returns>`true` if the corresponding elements in `left` and `right` are equal and ASCII; `false` otherwise.</returns>
  public static bool Equals(ReadOnlySpan<byte> left, ReadOnlySpan<byte> right);

  /// <summary>Determines whether the provided buffers contain equal ASCII characters.</summary>
  /// <param name="left">The buffer to compare with `right`.</param>
  /// <param name="right">The buffer to compare with `left`.</param>
  /// <returns>`true` if the corresponding elements in `left` and `right` are equal and ASCII; `false` otherwise.</returns>
  public static bool Equals(ReadOnlySpan<byte> left, ReadOnlySpan<char> right);

  /// <summary>Determines whether the provided buffers contain equal ASCII characters.</summary>
  /// <param name="left">The buffer to compare with `right`.</param>
  /// <param name="right">The buffer to compare with `left`.</param>
  /// <returns>`true` if the corresponding elements in `left` and `right` are equal and ASCII; `false` otherwise.</returns>
  public static bool Equals(ReadOnlySpan<char> left, ReadOnlySpan<byte> right);

  /// <summary>Determines whether the provided buffers contain equal ASCII characters.</summary>
  /// <param name="left">The buffer to compare with `right`.</param>
  /// <param name="right">The buffer to compare with `left`.</param>
  /// <returns>`true` if the corresponding elements in `left` and `right` are equal and ASCII; `false` otherwise.</returns>
  public static bool Equals(ReadOnlySpan<char> left, ReadOnlySpan<char> right);

  /// <summary>Determines whether the provided buffers contain equal ASCII characters, ignoring case considerations.</summary>
  /// <param name="left">The buffer to compare with `right`.</param>
  /// <param name="right">The buffer to compare with `left`.</param>
  /// <returns>`true` if the corresponding elements in `left` and `right` are equal ignoring case considerations and ASCII; `false` otherwise.</returns>
  public static bool EqualsIgnoreCase(ReadOnlySpan<byte> left, ReadOnlySpan<byte> right);

  /// <summary>Determines whether the provided buffers contain equal ASCII characters, ignoring case considerations.</summary>
  /// <param name="left">The buffer to compare with `right`.</param>
  /// <param name="right">The buffer to compare with `left`.</param>
  /// <returns>`true` if the corresponding elements in `left` and `right` are equal ignoring case considerations and ASCII; `false` otherwise.</returns>
  public static bool EqualsIgnoreCase(ReadOnlySpan<byte> left, ReadOnlySpan<char> right);

  /// <summary>Determines whether the provided buffers contain equal ASCII characters, ignoring case considerations.</summary>
  /// <param name="left">The buffer to compare with `right`.</param>
  /// <param name="right">The buffer to compare with `left`.</param>
  /// <returns>`true` if the corresponding elements in `left` and `right` are equal ignoring case considerations and ASCII; `false` otherwise.</returns>
  public static bool EqualsIgnoreCase(ReadOnlySpan<char> left, ReadOnlySpan<byte> right);

  /// <summary>Determines whether the provided buffers contain equal ASCII characters, ignoring case considerations.</summary>
  /// <param name="left">The buffer to compare with `right`.</param>
  /// <param name="right">The buffer to compare with `left`.</param>
  /// <returns>`true` if the corresponding elements in `left` and `right` are equal ignoring case considerations and ASCII; `false` otherwise.</returns>
  public static bool EqualsIgnoreCase(ReadOnlySpan<char> left, ReadOnlySpan<char> right);

  /// <summary>Copies text from a source buffer to a destination buffer, converting from UTF-16 to ASCII during the copy.</summary>
  /// <param name="source">The source buffer from which UTF-16 text is read.</param>
  /// <param name="destination">The destination buffer to which ASCII text is written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes actually written to `destination`. It's the same as the number of chars actually read from `source`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus FromUtf16(ReadOnlySpan<char> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Determines whether the provided value is ASCII byte.</summary>
  /// <param name="value">The value to inspect.</param>
  /// <returns>`true` if `value` is ASCII, `false` otherwise.</returns>
  public static bool IsValid(byte value);

  /// <summary>Determines whether the provided value is ASCII char.</summary>
  /// <param name="value">The value to inspect.</param>
  /// <returns>`true` if `value` is ASCII, `false` otherwise.</returns>
  public static bool IsValid(char value);

  /// <summary>Determines whether the provided value contains only ASCII bytes.</summary>
  /// <param name="value">The value to inspect.</param>
  /// <returns>`true` if `value` contains only ASCII bytes or is empty; `false` otherwise.</returns>
  public static bool IsValid(ReadOnlySpan<byte> value);

  /// <summary>Determines whether the provided value contains only ASCII chars.</summary>
  /// <param name="value">The value to inspect.</param>
  /// <returns>`true` if `value` contains only ASCII chars or is empty; `false` otherwise.</returns>
  public static bool IsValid(ReadOnlySpan<char> value);

  /// <summary>Copies text from a source buffer to a destination buffer, converting ASCII letters to lowercase during the copy.</summary>
  /// <param name="source">The source buffer from which ASCII text is read.</param>
  /// <param name="destination">The destination buffer to which lowercase text is written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes actually written to `destination`. It's the same as the number of bytes actually read from `source`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToLower(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Copies text from a source buffer to a destination buffer, converting ASCII letters to lowercase during the copy.</summary>
  /// <param name="source">The source buffer from which ASCII text is read.</param>
  /// <param name="destination">The destination buffer to which lowercase text is written.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters actually written to `destination`. It's the same as the number of bytes actually read from `source`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToLower(ReadOnlySpan<byte> source, Span<char> destination, out int charsWritten);

  /// <summary>Copies text from a source buffer to a destination buffer, converting ASCII letters to lowercase during the copy.</summary>
  /// <param name="source">The source buffer from which ASCII text is read.</param>
  /// <param name="destination">The destination buffer to which lowercase text is written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes actually written to `destination`. It's the same as the number of characters actually read from `source`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToLower(ReadOnlySpan<char> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Copies text from a source buffer to a destination buffer, converting ASCII letters to lowercase during the copy.</summary>
  /// <param name="source">The source buffer from which ASCII text is read.</param>
  /// <param name="destination">The destination buffer to which lowercase text is written.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters actually written to `destination`. It's the same as the number of characters actually read from `source`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToLower(ReadOnlySpan<char> source, Span<char> destination, out int charsWritten);

  /// <summary>Performs in-place uppercase conversion.</summary>
  /// <param name="value">The ASCII text buffer.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of processed bytes.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToLowerInPlace(Span<byte> value, out int bytesWritten);

  /// <summary>Performs in-place uppercase conversion.</summary>
  /// <param name="value">The ASCII text buffer.</param>
  /// <param name="charsWritten">When this method returns, contains the number of processed characters.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToLowerInPlace(Span<char> value, out int charsWritten);

  /// <summary>Copies text from a source buffer to a destination buffer, converting ASCII letters to uppercase during the copy.</summary>
  /// <param name="source">The source buffer from which ASCII text is read.</param>
  /// <param name="destination">The destination buffer to which uppercase text is written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes actually written to `destination`. It's the same as the number of bytes actually read from `source`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToUpper(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Copies text from a source buffer to a destination buffer, converting ASCII letters to uppercase during the copy.</summary>
  /// <param name="source">The source buffer from which ASCII text is read.</param>
  /// <param name="destination">The destination buffer to which uppercase text is written.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters actually written to `destination`. It's the same as the number of bytes actually read from `source`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToUpper(ReadOnlySpan<byte> source, Span<char> destination, out int charsWritten);

  /// <summary>Copies text from a source buffer to a destination buffer, converting ASCII letters to uppercase during the copy.</summary>
  /// <param name="source">The source buffer from which ASCII text is read.</param>
  /// <param name="destination">The destination buffer to which uppercase text is written.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes actually written to `destination`. It's the same as the number of characters actually read from `source`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToUpper(ReadOnlySpan<char> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Copies text from a source buffer to a destination buffer, converting ASCII letters to uppercase during the copy.</summary>
  /// <param name="source">The source buffer from which ASCII text is read.</param>
  /// <param name="destination">The destination buffer to which uppercase text is written.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters actually written to `destination`. It's the same as the number of characters actually read from `source`.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToUpper(ReadOnlySpan<char> source, Span<char> destination, out int charsWritten);

  /// <summary>Performs in-place lowercase conversion.</summary>
  /// <param name="value">The ASCII text buffer.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of processed bytes.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToUpperInPlace(Span<byte> value, out int bytesWritten);

  /// <summary>Performs in-place lowercase conversion.</summary>
  /// <param name="value">The ASCII text buffer.</param>
  /// <param name="charsWritten">When this method returns, contains the number of processed characters.</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToUpperInPlace(Span<char> value, out int charsWritten);

  /// <summary>Copies text from a source buffer to a destination buffer, converting from ASCII to UTF-16 during the copy.</summary>
  /// <param name="source">The source buffer from which ASCII text is read.</param>
  /// <param name="destination">The destination buffer to which UTF-16 text is written.</param>
  /// <param name="charsWritten">When this method returns, contains the number of chars actually written to `destination`. It's the same as the number of bytes actually read from `source`</param>
  /// <returns>An `System.Buffers.OperationStatus` describing the result of the operation.</returns>
  public static OperationStatus ToUtf16(ReadOnlySpan<byte> source, Span<char> destination, out int charsWritten);

  /// <summary>Trims all leading and trailing ASCII whitespaces from the buffer.</summary>
  /// <param name="value">The ASCII buffer.</param>
  /// <returns>The range of the untrimmed data.</returns>
  public static Range Trim(ReadOnlySpan<byte> value);

  /// <summary>Trims all leading and trailing ASCII whitespaces from the buffer.</summary>
  /// <param name="value">The ASCII buffer.</param>
  /// <returns>The range of the untrimmed data.</returns>
  public static Range Trim(ReadOnlySpan<char> value);

  /// <summary>Trims all trailing ASCII whitespaces from the buffer.</summary>
  /// <param name="value">The ASCII buffer.</param>
  /// <returns>The range of the untrimmed data.</returns>
  public static Range TrimEnd(ReadOnlySpan<byte> value);

  /// <summary>Trims all trailing ASCII whitespaces from the buffer.</summary>
  /// <param name="value">The ASCII buffer.</param>
  /// <returns>The range of the untrimmed data.</returns>
  public static Range TrimEnd(ReadOnlySpan<char> value);

  /// <summary>Trims all leading ASCII whitespaces from the buffer.</summary>
  /// <param name="value">The ASCII buffer.</param>
  /// <returns>The range of the untrimmed data.</returns>
  public static Range TrimStart(ReadOnlySpan<byte> value);

  /// <summary>Trims all leading ASCII whitespaces from the buffer.</summary>
  /// <param name="value">The ASCII buffer.</param>
  /// <returns>The range of the untrimmed data.</returns>
  public static Range TrimStart(ReadOnlySpan<char> value);
}
