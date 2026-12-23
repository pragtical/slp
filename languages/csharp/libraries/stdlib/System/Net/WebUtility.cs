using System.Net;

/// <summary>Provides methods for encoding and decoding URLs when processing Web requests.</summary>
public class WebUtility {

  /// <summary>Converts a string that has been HTML-encoded for HTTP transmission into a decoded string.</summary>
  /// <param name="value">The string to decode.</param>
  /// <returns>A decoded string.</returns>
  public static string HtmlDecode(string value);

  /// <summary>Converts a string that has been HTML-encoded into a decoded string, and sends the decoded string to a `System.IO.TextWriter` output stream.</summary>
  /// <param name="value">The string to decode.</param>
  /// <param name="output">A `System.IO.TextWriter` stream of output.</param>
  /// <exception cref="T:System.ArgumentNullException">The `output` parameter cannot be `null` if the `value` parameter is not `null`.</exception>
  public static void HtmlDecode(string value, TextWriter output);

  /// <summary>Converts a string to an HTML-encoded string.</summary>
  /// <param name="value">The string to encode.</param>
  /// <returns>An encoded string.</returns>
  public static string HtmlEncode(string value);

  /// <summary>Converts a string into an HTML-encoded string, and returns the output as a `System.IO.TextWriter` stream of output.</summary>
  /// <param name="value">The string to encode.</param>
  /// <param name="output">A `System.IO.TextWriter` output stream.</param>
  /// <exception cref="T:System.ArgumentNullException">The `output` parameter cannot be `null` if the `value` parameter is not `null`.</exception>
  public static void HtmlEncode(string value, TextWriter output);

  /// <summary>Converts a string that has been encoded for transmission in a URL into a decoded string.</summary>
  /// <param name="encodedValue">A URL-encoded string to decode.</param>
  /// <returns>A decoded string.</returns>
  public static string UrlDecode(string encodedValue);

  /// <summary>Converts an encoded byte array that has been encoded for transmission in a URL into a decoded byte array.</summary>
  /// <param name="encodedValue">A URL-encoded `System.Byte` array to decode.</param>
  /// <param name="offset">The offset, in bytes, from the start of the `System.Byte` array to decode.</param>
  /// <param name="count">The count, in bytes, to decode from the `System.Byte` array.</param>
  /// <returns>A decoded `System.Byte` array.</returns>
  public static byte[] UrlDecodeToBytes(byte[] encodedValue, int offset, int count);

  /// <summary>Converts a text string into a URL-encoded string.</summary>
  /// <param name="value">The text to URL-encode.</param>
  /// <returns>A URL-encoded string.</returns>
  public static string UrlEncode(string value);

  /// <summary>Converts a byte array into a URL-encoded byte array.</summary>
  /// <param name="value">The `System.Byte` array to URL-encode.</param>
  /// <param name="offset">The offset, in bytes, from the start of the `System.Byte` array to encode.</param>
  /// <param name="count">The count, in bytes, to encode from the `System.Byte` array.</param>
  /// <returns>An encoded `System.Byte` array.</returns>
  public static byte[] UrlEncodeToBytes(byte[] value, int offset, int count);
}
