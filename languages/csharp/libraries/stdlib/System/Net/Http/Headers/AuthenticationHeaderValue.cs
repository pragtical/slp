using System.Net.Http.Headers;

/// <summary>Represents authentication information in Authorization, ProxyAuthorization, WWW-Authenticate, and Proxy-Authenticate header values.</summary>
public class AuthenticationHeaderValue {

  /// <summary>Gets the credentials containing the authentication information of the user agent for the resource being requested.</summary>
  /// <returns>The credentials containing the authentication information.</returns>
  public string Parameter { get; }

  /// <summary>Gets the scheme to use for authorization.</summary>
  /// <returns>The scheme to use for authorization.</returns>
  public string Scheme { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.AuthenticationHeaderValue` class.</summary>
  /// <param name="scheme">The scheme to use for authorization.</param>
  public AuthenticationHeaderValue(string scheme);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.AuthenticationHeaderValue` class.</summary>
  /// <param name="scheme">The scheme to use for authorization.</param>
  /// <param name="parameter">The credentials containing the authentication information of the user agent for the resource being requested.</param>
  public AuthenticationHeaderValue(string scheme, string parameter);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.AuthenticationHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.AuthenticationHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.AuthenticationHeaderValue` instance.</summary>
  /// <param name="input">A string that represents authentication header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid authentication header value information.</exception>
  /// <returns>An `System.Net.Http.Headers.AuthenticationHeaderValue` instance.</returns>
  public static AuthenticationHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.AuthenticationHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.AuthenticationHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.AuthenticationHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.AuthenticationHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out AuthenticationHeaderValue parsedValue);
}
