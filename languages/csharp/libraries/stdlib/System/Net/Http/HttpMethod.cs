using System.Net.Http;

/// <summary>A helper class for retrieving and comparing standard HTTP methods and for creating new HTTP methods.</summary>
public class HttpMethod {

  /// <summary>Gets the HTTP CONNECT protocol method.</summary>
  /// <returns>The HTTP CONNECT method.</returns>
  public static HttpMethod Connect { get; }

  /// <summary>Represents an HTTP DELETE protocol method.</summary>
  /// <returns>The HTTP DELETE method.</returns>
  public static HttpMethod Delete { get; }

  /// <summary>Represents an HTTP GET protocol method.</summary>
  /// <returns>The HTTP GET method.</returns>
  public static HttpMethod Get { get; }

  /// <summary>Represents an HTTP HEAD protocol method. The HEAD method is identical to GET except that the server only returns message-headers in the response, without a message-body.</summary>
  /// <returns>The HTTP HEAD method.</returns>
  public static HttpMethod Head { get; }

  /// <summary>An HTTP method.</summary>
  /// <returns>An HTTP method represented as a `System.String`.</returns>
  public string Method { get; }

  /// <summary>Represents an HTTP OPTIONS protocol method.</summary>
  /// <returns>The HTTP OPTIONS method.</returns>
  public static HttpMethod Options { get; }

  /// <summary>Gets the HTTP PATCH protocol method.</summary>
  /// <returns>The HTTP PATCH protocol method.</returns>
  public static HttpMethod Patch { get; }

  /// <summary>Represents an HTTP POST protocol method that is used to post a new entity as an addition to a URI.</summary>
  /// <returns>The HTTP POST method.</returns>
  public static HttpMethod Post { get; }

  /// <summary>Represents an HTTP PUT protocol method that is used to replace an entity identified by a URI.</summary>
  /// <returns>The HTTP PUT method.</returns>
  public static HttpMethod Put { get; }

  /// <summary>Gets the HTTP QUERY protocol method.</summary>
  /// <returns>The HTTP QUERY method.</returns>
  public static HttpMethod Query { get; }

  /// <summary>Represents an HTTP TRACE protocol method.</summary>
  /// <returns>The HTTP TRACE method.</returns>
  public static HttpMethod Trace { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpMethod` class with a specific HTTP method.</summary>
  /// <param name="method">The HTTP method.</param>
  public HttpMethod(string method);

  /// <summary>Determines whether the specified `System.Net.Http.HttpMethod` is equal to the current `System.Object`.</summary>
  /// <param name="other">The HTTP method to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(HttpMethod other);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Object`.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for this type.</summary>
  /// <returns>A hash code for the current `System.Object`.</returns>
  public int GetHashCode();

  /// <summary>Parses the provided `method` into an `System.Net.Http.HttpMethod` instance.</summary>
  /// <param name="method">The method to parse.</param>
  /// <returns>An `System.Net.Http.HttpMethod` instance for the provided `method`.</returns>
  public static HttpMethod Parse(ReadOnlySpan<char> method);

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string representing the current object.</returns>
  public string ToString();
}
