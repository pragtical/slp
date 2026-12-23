using System.Net;

/// <summary>Provides a set of properties and methods that are used to manage cookies. This class cannot be inherited.</summary>
public class Cookie {

  /// <summary>Gets or sets a comment that the server can add to a `System.Net.Cookie`.</summary>
  /// <returns>An optional comment to document intended usage for this `System.Net.Cookie`.</returns>
  public string Comment { get; set; }

  /// <summary>Gets or sets a URI comment that the server can provide with a `System.Net.Cookie`.</summary>
  /// <returns>An optional comment that represents the intended usage of the URI reference for this `System.Net.Cookie`. The value must conform to URI format.</returns>
  public Uri CommentUri { get; set; }

  /// <summary>Gets or sets the discard flag set by the server.</summary>
  /// <returns>`true` if the client is to discard the `System.Net.Cookie` at the end of the current session; otherwise, `false`. The default is `false`.</returns>
  public bool Discard { get; set; }

  /// <summary>Gets or sets the URI for which the `System.Net.Cookie` is valid.</summary>
  /// <returns>The URI for which the `System.Net.Cookie` is valid.</returns>
  public string Domain { get; set; }

  /// <summary>Gets or sets the current state of the `System.Net.Cookie`.</summary>
  /// <returns>`true` if the `System.Net.Cookie` has expired; otherwise, `false`. The default is `false`.</returns>
  public bool Expired { get; set; }

  /// <summary>Gets or sets the expiration date and time for the `System.Net.Cookie` as a `System.DateTime`.</summary>
  /// <returns>The expiration date and time for the `System.Net.Cookie` as a `System.DateTime` instance.</returns>
  public DateTime Expires { get; set; }

  /// <summary>Determines whether a page script or other active content can access this cookie.</summary>
  /// <returns>Boolean value that determines whether a page script or other active content can access this cookie.</returns>
  public bool HttpOnly { get; set; }

  /// <summary>Gets or sets the name for the `System.Net.Cookie`.</summary>
  /// <exception cref="T:System.Net.CookieException">The value specified for a set operation is `null` or the empty string -or- The value specified for a set operation contained an illegal character. The following characters must not be used inside the `System.Net.Cookie.Name` property: equal sign, semicolon, comma, newline (\n), return (\r), tab (\t), and space character. The dollar sign character ("$") cannot be the first character.</exception>
  /// <returns>The name for the `System.Net.Cookie`.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the URIs to which the `System.Net.Cookie` applies.</summary>
  /// <returns>The URIs to which the `System.Net.Cookie` applies.</returns>
  public string Path { get; set; }

  /// <summary>Gets or sets a list of TCP ports that the `System.Net.Cookie` applies to.</summary>
  /// <exception cref="T:System.Net.CookieException">The value specified for a set operation could not be parsed or is not enclosed in double quotes.</exception>
  /// <returns>The list of TCP ports that the `System.Net.Cookie` applies to.</returns>
  public string Port { get; set; }

  /// <summary>Gets or sets the security level of a `System.Net.Cookie`.</summary>
  /// <returns>`true` if the client is only to return the cookie in subsequent requests if those requests use Secure Hypertext Transfer Protocol (HTTPS); otherwise, `false`. The default is `false`.</returns>
  public bool Secure { get; set; }

  /// <summary>Gets the time when the cookie was issued as a `System.DateTime`.</summary>
  /// <returns>The time when the cookie was issued as a `System.DateTime`.</returns>
  public DateTime TimeStamp { get; }

  /// <summary>Gets or sets the `System.Net.Cookie.Value` for the `System.Net.Cookie`.</summary>
  /// <returns>The `System.Net.Cookie.Value` for the `System.Net.Cookie`.</returns>
  public string Value { get; set; }

  /// <summary>Gets or sets the version of HTTP state maintenance to which the cookie conforms.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a version is not allowed.</exception>
  /// <returns>The version of HTTP state maintenance to which the cookie conforms.</returns>
  public int Version { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Cookie` class.</summary>
  public Cookie();

  /// <summary>Initializes a new instance of the `System.Net.Cookie` class with a specified `System.Net.Cookie.Name` and `System.Net.Cookie.Value`.</summary>
  /// <param name="name">The name of a `System.Net.Cookie`. The following characters must not be used inside `name`: equal sign, semicolon, comma, newline (\n), return (\r), tab (\t), and space character. The dollar sign character ("$") cannot be the first character.</param>
  /// <param name="value">The value of a `System.Net.Cookie`. The following characters must not be used inside `value`: semicolon, comma.</param>
  /// <exception cref="T:System.Net.CookieException">The `name` parameter is `null`. -or- The `name` parameter is of zero length. -or- The `name` parameter contains an invalid character. -or- The `value` parameter is `null` . -or - The `value` parameter contains a string not enclosed in quotes that contains an invalid character.</exception>
  public Cookie(string name, string value);

  /// <summary>Initializes a new instance of the `System.Net.Cookie` class with a specified `System.Net.Cookie.Name`, `System.Net.Cookie.Value`, and `System.Net.Cookie.Path`.</summary>
  /// <param name="name">The name of a `System.Net.Cookie`. The following characters must not be used inside `name`: equal sign, semicolon, comma, newline (\n), return (\r), tab (\t), and space character. The dollar sign character ("$") cannot be the first character.</param>
  /// <param name="value">The value of a `System.Net.Cookie`. The following characters must not be used inside `value`: semicolon, comma.</param>
  /// <param name="path">The subset of URIs on the origin server to which this `System.Net.Cookie` applies. The default value is "/".</param>
  /// <exception cref="T:System.Net.CookieException">The `name` parameter is `null`. -or- The `name` parameter is of zero length. -or- The `name` parameter contains an invalid character. -or- The `value` parameter is `null` . -or - The `value` parameter contains a string not enclosed in quotes that contains an invalid character.</exception>
  public Cookie(string name, string value, string path);

  /// <summary>Initializes a new instance of the `System.Net.Cookie` class with a specified `System.Net.Cookie.Name`, `System.Net.Cookie.Value`, `System.Net.Cookie.Path`, and `System.Net.Cookie.Domain`.</summary>
  /// <param name="name">The name of a `System.Net.Cookie`. The following characters must not be used inside `name`: equal sign, semicolon, comma, newline (\n), return (\r), tab (\t), and space character. The dollar sign character ("$") cannot be the first character.</param>
  /// <param name="value">The value of a `System.Net.Cookie` object. The following characters must not be used inside `value`: semicolon, comma.</param>
  /// <param name="path">The subset of URIs on the origin server to which this `System.Net.Cookie` applies. The default value is "/".</param>
  /// <param name="domain">The optional internet domain for which this `System.Net.Cookie` is valid. The default value is the host this `System.Net.Cookie` has been received from.</param>
  /// <exception cref="T:System.Net.CookieException">The `name` parameter is `null`. -or- The `name` parameter is of zero length. -or- The `name` parameter contains an invalid character. -or- The `value` parameter is `null` . -or - The `value` parameter contains a string not enclosed in quotes that contains an invalid character.</exception>
  public Cookie(string name, string value, string path, string domain);

  /// <summary>Overrides the `System.Object.Equals(System.Object)` method.</summary>
  /// <param name="comparand">A reference to a `System.Net.Cookie`.</param>
  /// <returns>Returns `true` if the `System.Net.Cookie` is equal to `comparand`. Two `System.Net.Cookie` instances are equal if their `System.Net.Cookie.Name`, `System.Net.Cookie.Value`, `System.Net.Cookie.Path`, `System.Net.Cookie.Domain`, and `System.Net.Cookie.Version` properties are equal. `System.Net.Cookie.Name` and `System.Net.Cookie.Domain` string comparisons are case-insensitive.</returns>
  public bool Equals(object comparand);

  /// <summary>Overrides the `System.Object.GetHashCode` method.</summary>
  /// <returns>The 32-bit signed integer hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Overrides the `System.Object.ToString` method.</summary>
  /// <returns>Returns a string representation of this `System.Net.Cookie` object that is suitable for including in a HTTP Cookie: request header.</returns>
  public string ToString();
}
