using System.Web;

/// <summary>Provides methods for encoding and decoding URLs when processing Web requests. This class cannot be inherited.</summary>
public class HttpUtility {

  /// <summary>Initializes a new instance of the `System.Web.HttpUtility` class.</summary>
  public HttpUtility();

  /// <summary>Minimally converts a string to an HTML-encoded string.</summary>
  /// <param name="s">The string to encode.</param>
  /// <returns>An encoded string.</returns>
  public static string HtmlAttributeEncode(string s);

  /// <summary>Minimally converts a string into an HTML-encoded string and sends the encoded string to a `System.IO.TextWriter` output stream.</summary>
  /// <param name="s">The string to encode.</param>
  /// <param name="output">A `System.IO.TextWriter` output stream.</param>
  public static void HtmlAttributeEncode(string s, TextWriter output);

  /// <summary>Converts a string that has been HTML-encoded for HTTP transmission into a decoded string.</summary>
  /// <param name="s">The string to decode.</param>
  /// <returns>A decoded string.</returns>
  public static string HtmlDecode(string s);

  /// <summary>Converts a string that has been HTML-encoded into a decoded string, and sends the decoded string to a `System.IO.TextWriter` output stream.</summary>
  /// <param name="s">The string to decode.</param>
  /// <param name="output">A `System.IO.TextWriter` stream of output.</param>
  public static void HtmlDecode(string s, TextWriter output);

  /// <summary>Converts an object's string representation into an HTML-encoded string, and returns the encoded string.</summary>
  /// <param name="value">An object.</param>
  /// <returns>An encoded string.</returns>
  public static string HtmlEncode(object value);

  /// <summary>Converts a string to an HTML-encoded string.</summary>
  /// <param name="s">The string to encode.</param>
  /// <returns>An encoded string.</returns>
  public static string HtmlEncode(string s);

  /// <summary>Converts a string into an HTML-encoded string, and returns the output as a `System.IO.TextWriter` stream of output.</summary>
  /// <param name="s">The string to encode.</param>
  /// <param name="output">A `System.IO.TextWriter` output stream.</param>
  public static void HtmlEncode(string s, TextWriter output);

  /// <summary>Encodes a string.</summary>
  /// <param name="value">A string to encode.</param>
  /// <returns>An encoded string.</returns>
  public static string JavaScriptStringEncode(string value);

  /// <summary>Encodes a string.</summary>
  /// <param name="value">A string to encode.</param>
  /// <param name="addDoubleQuotes">A value that indicates whether double quotation marks will be included around the encoded string.</param>
  /// <returns>An encoded string.</returns>
  public static string JavaScriptStringEncode(string value, bool addDoubleQuotes);

  /// <summary>Parses a query string into a `System.Collections.Specialized.NameValueCollection` using `System.Text.Encoding.UTF8` encoding.</summary>
  /// <param name="query">The query string to parse.</param>
  /// <exception cref="T:System.ArgumentNullException">`query` is `null`.</exception>
  /// <returns>A `System.Collections.Specialized.NameValueCollection` of query parameters and values.</returns>
  public static NameValueCollection ParseQueryString(string query);

  /// <summary>Parses a query string into a `System.Collections.Specialized.NameValueCollection` using the specified `System.Text.Encoding`.</summary>
  /// <param name="query">The query string to parse.</param>
  /// <param name="encoding">The `System.Text.Encoding` to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`query` is `null`. -or- `encoding` is `null`.</exception>
  /// <returns>A `System.Collections.Specialized.NameValueCollection` of query parameters and values.</returns>
  public static NameValueCollection ParseQueryString(string query, Encoding encoding);

  /// <summary>Converts a URL-encoded byte array into a decoded string using the specified encoding object, starting at the specified position in the array, and continuing for the specified number of bytes.</summary>
  /// <param name="bytes">The array of bytes to decode.</param>
  /// <param name="offset">The position in the byte to begin decoding.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <param name="e">The `System.Text.Encoding` object that specifies the decoding scheme.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`, but `count` does not equal `0`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than `0` or greater than the length of the `bytes` array. -or- `count` is less than `0`, or `count` + `offset` is greater than the length of the `bytes` array.</exception>
  /// <returns>A decoded string.</returns>
  public static string UrlDecode(byte[] bytes, int offset, int count, Encoding e);

  /// <summary>Converts a URL-encoded byte array into a decoded string using the specified decoding object.</summary>
  /// <param name="bytes">The array of bytes to decode.</param>
  /// <param name="e">The `System.Text.Encoding` that specifies the decoding scheme.</param>
  /// <returns>A decoded string.</returns>
  public static string UrlDecode(byte[] bytes, Encoding e);

  /// <summary>Converts a string that has been encoded for transmission in a URL into a decoded string.</summary>
  /// <param name="str">The string to decode.</param>
  /// <returns>A decoded string.</returns>
  public static string UrlDecode(string str);

  /// <summary>Converts a URL-encoded string into a decoded string, using the specified encoding object.</summary>
  /// <param name="str">The string to decode.</param>
  /// <param name="e">The `System.Text.Encoding` that specifies the decoding scheme.</param>
  /// <returns>A decoded string.</returns>
  public static string UrlDecode(string str, Encoding e);

  /// <summary>Converts a URL-encoded array of bytes into a decoded array of bytes.</summary>
  /// <param name="bytes">The array of bytes to decode.</param>
  /// <returns>A decoded array of bytes.</returns>
  public static byte[] UrlDecodeToBytes(byte[] bytes);

  /// <summary>Converts a URL-encoded array of bytes into a decoded array of bytes, starting at the specified position in the array and continuing for the specified number of bytes.</summary>
  /// <param name="bytes">The array of bytes to decode.</param>
  /// <param name="offset">The position in the byte array at which to begin decoding.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`, but `count` does not equal `0`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than `0` or greater than the length of the `bytes` array. -or- `count` is less than `0`, or `count` + `offset` is greater than the length of the `bytes` array.</exception>
  /// <returns>A decoded array of bytes.</returns>
  public static byte[] UrlDecodeToBytes(byte[] bytes, int offset, int count);

  /// <summary>Converts a URL-encoded string into a decoded array of bytes.</summary>
  /// <param name="str">The string to decode.</param>
  /// <returns>A decoded array of bytes.</returns>
  public static byte[] UrlDecodeToBytes(string str);

  /// <summary>Converts a URL-encoded string into a decoded array of bytes using the specified decoding object.</summary>
  /// <param name="str">The string to decode.</param>
  /// <param name="e">The `System.Text.Encoding` object that specifies the decoding scheme.</param>
  /// <returns>A decoded array of bytes.</returns>
  public static byte[] UrlDecodeToBytes(string str, Encoding e);

  /// <summary>Converts a byte array into an encoded URL string.</summary>
  /// <param name="bytes">The array of bytes to encode.</param>
  /// <returns>An encoded string.</returns>
  public static string UrlEncode(byte[] bytes);

  /// <summary>Converts a byte array into a URL-encoded string, starting at the specified position in the array and continuing for the specified number of bytes.</summary>
  /// <param name="bytes">The array of bytes to encode.</param>
  /// <param name="offset">The position in the byte array at which to begin encoding.</param>
  /// <param name="count">The number of bytes to encode.</param>
  /// <returns>An encoded string.</returns>
  public static string UrlEncode(byte[] bytes, int offset, int count);

  /// <summary>Encodes a URL string.</summary>
  /// <param name="str">The text to encode.</param>
  /// <returns>An encoded string.</returns>
  public static string UrlEncode(string str);

  /// <summary>Encodes a URL string using the specified encoding object.</summary>
  /// <param name="str">The text to encode.</param>
  /// <param name="e">The `System.Text.Encoding` object that specifies the encoding scheme.</param>
  /// <returns>An encoded string.</returns>
  public static string UrlEncode(string str, Encoding e);

  /// <summary>Converts an array of bytes into a URL-encoded array of bytes.</summary>
  /// <param name="bytes">The array of bytes to encode.</param>
  /// <returns>An encoded array of bytes.</returns>
  public static byte[] UrlEncodeToBytes(byte[] bytes);

  /// <summary>Converts an array of bytes into a URL-encoded array of bytes, starting at the specified position in the array and continuing for the specified number of bytes.</summary>
  /// <param name="bytes">The array of bytes to encode.</param>
  /// <param name="offset">The position in the byte array at which to begin encoding.</param>
  /// <param name="count">The number of bytes to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`, but `count` does not equal `0`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is less than `0` or greater than the length of the `bytes` array. -or- `count` is less than `0`, or `count` + `offset` is greater than the length of the `bytes` array.</exception>
  /// <returns>An encoded array of bytes.</returns>
  public static byte[] UrlEncodeToBytes(byte[] bytes, int offset, int count);

  /// <summary>Converts a string into a URL-encoded array of bytes.</summary>
  /// <param name="str">The string to encode.</param>
  /// <returns>An encoded array of bytes.</returns>
  public static byte[] UrlEncodeToBytes(string str);

  /// <summary>Converts a string into a URL-encoded array of bytes using the specified encoding object.</summary>
  /// <param name="str">The string to encode.</param>
  /// <param name="e">The `System.Text.Encoding` that specifies the encoding scheme.</param>
  /// <returns>An encoded array of bytes.</returns>
  public static byte[] UrlEncodeToBytes(string str, Encoding e);

  /// <summary>Converts a string into a Unicode string.</summary>
  /// <param name="str">The string to convert.</param>
  /// <returns>A Unicode string in %`UnicodeValue` notation.</returns>
  public static string UrlEncodeUnicode(string str);

  /// <summary>Converts a Unicode string into an array of bytes.</summary>
  /// <param name="str">The string to convert.</param>
  /// <returns>A byte array.</returns>
  public static byte[] UrlEncodeUnicodeToBytes(string str);

  /// <summary>Do not use; intended only for browser compatibility. Use `System.Web.HttpUtility.UrlEncode(System.String)`.</summary>
  /// <param name="str">The text to encode.</param>
  /// <returns>The encoded text.</returns>
  public static string UrlPathEncode(string str);
}
