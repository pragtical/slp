using System.Net.Http.Headers;

/// <summary>Represents the value of the Cache-Control header.</summary>
public class CacheControlHeaderValue {

  /// <summary>Cache-extension tokens, each with an optional assigned value.</summary>
  /// <returns>A collection of cache-extension tokens each with an optional assigned value.</returns>
  public ICollection<NameValueHeaderValue> Extensions { get; }

  /// <summary>The maximum age, specified in seconds, that the HTTP client is willing to accept a response.</summary>
  /// <returns>The time in seconds.</returns>
  public Nullable<TimeSpan> MaxAge { get; set; }

  /// <summary>Whether an HTTP client is willing to accept a response that has exceeded its expiration time.</summary>
  /// <returns>`true` if the HTTP client is willing to accept a response that has exceed the expiration time; otherwise, `false`.</returns>
  public bool MaxStale { get; set; }

  /// <summary>The maximum time, in seconds, an HTTP client is willing to accept a response that has exceeded its expiration time.</summary>
  /// <returns>The time in seconds.</returns>
  public Nullable<TimeSpan> MaxStaleLimit { get; set; }

  /// <summary>The freshness lifetime, in seconds, that an HTTP client is willing to accept a response.</summary>
  /// <returns>The time in seconds.</returns>
  public Nullable<TimeSpan> MinFresh { get; set; }

  /// <summary>Whether the origin server require revalidation of a cache entry on any subsequent use when the cache entry becomes stale.</summary>
  /// <returns>`true` if the origin server requires revalidation of a cache entry on any subsequent use when the entry becomes stale; otherwise, `false`.</returns>
  public bool MustRevalidate { get; set; }

  /// <summary>Whether an HTTP client is willing to accept a cached response.</summary>
  /// <returns>`true` if the HTTP client is not willing to accept a cached response; otherwise, `false`.</returns>
  public bool NoCache { get; set; }

  /// <summary>A collection of fieldnames in the "no-cache" directive in a cache-control header field on an HTTP response.</summary>
  /// <returns>A collection of fieldnames.</returns>
  public ICollection<string> NoCacheHeaders { get; }

  /// <summary>Whether a cache must not store any part of either the HTTP request message or any response.</summary>
  /// <returns>`true` if a cache must not store any part of either the HTTP request message or any response; otherwise, `false`.</returns>
  public bool NoStore { get; set; }

  /// <summary>Whether a cache or proxy must not change any aspect of the entity-body.</summary>
  /// <returns>`true` if a cache or proxy must not change any aspect of the entity-body; otherwise, `false`.</returns>
  public bool NoTransform { get; set; }

  /// <summary>Whether a cache should either respond using a cached entry that is consistent with the other constraints of the HTTP request, or respond with a 504 (Gateway Timeout) status.</summary>
  /// <returns>`true` if a cache should either respond using a cached entry that is consistent with the other constraints of the HTTP request, or respond with a 504 (Gateway Timeout) status; otherwise, `false`.</returns>
  public bool OnlyIfCached { get; set; }

  /// <summary>Whether all or part of the HTTP response message is intended for a single user and must not be cached by a shared cache.</summary>
  /// <returns>`true` if the HTTP response message is intended for a single user and must not be cached by a shared cache; otherwise, `false`.</returns>
  public bool Private { get; set; }

  /// <summary>A collection fieldnames in the "private" directive in a cache-control header field on an HTTP response.</summary>
  /// <returns>A collection of fieldnames.</returns>
  public ICollection<string> PrivateHeaders { get; }

  /// <summary>Whether the origin server require revalidation of a cache entry on any subsequent use when the cache entry becomes stale for shared user agent caches.</summary>
  /// <returns>`true` if the origin server requires revalidation of a cache entry on any subsequent use when the entry becomes stale for shared user agent caches; otherwise, `false`.</returns>
  public bool ProxyRevalidate { get; set; }

  /// <summary>Whether an HTTP response may be cached by any cache, even if it would normally be non-cacheable or cacheable only within a non- shared cache.</summary>
  /// <returns>`true` if the HTTP response may be cached by any cache, even if it would normally be non-cacheable or cacheable only within a non- shared cache; otherwise, `false`.</returns>
  public bool Public { get; set; }

  /// <summary>The shared maximum age, specified in seconds, in an HTTP response that overrides the "max-age" directive in a cache-control header or an Expires header for a shared cache.</summary>
  /// <returns>The time in seconds.</returns>
  public Nullable<TimeSpan> SharedMaxAge { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.CacheControlHeaderValue` class.</summary>
  public CacheControlHeaderValue();

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.CacheControlHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for a `System.Net.Http.Headers.CacheControlHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.CacheControlHeaderValue` instance.</summary>
  /// <param name="input">A string that represents cache-control header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid cache-control header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.CacheControlHeaderValue` instance.</returns>
  public static CacheControlHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.CacheControlHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.CacheControlHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.CacheControlHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.CacheControlHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out CacheControlHeaderValue parsedValue);
}
