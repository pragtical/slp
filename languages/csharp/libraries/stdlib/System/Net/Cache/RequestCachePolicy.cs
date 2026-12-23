using System.Net.Cache;

/// <summary>Defines an application's caching requirements for resources obtained by using `System.Net.WebRequest` objects.</summary>
public class RequestCachePolicy {

  /// <summary>Gets the `System.Net.Cache.RequestCacheLevel` value specified when this instance was constructed.</summary>
  /// <returns>A `System.Net.Cache.RequestCacheLevel` value that specifies the cache behavior for resources obtained using `System.Net.WebRequest` objects.</returns>
  public RequestCacheLevel Level { get; }

  /// <summary>Initializes a new instance of the `System.Net.Cache.RequestCachePolicy` class.</summary>
  public RequestCachePolicy();

  /// <summary>Initializes a new instance of the `System.Net.Cache.RequestCachePolicy` class. using the specified cache policy.</summary>
  /// <param name="level">A `System.Net.Cache.RequestCacheLevel` that specifies the cache behavior for resources obtained using `System.Net.WebRequest` objects.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">level is not a valid `System.Net.Cache.RequestCacheLevel`.value.</exception>
  public RequestCachePolicy(RequestCacheLevel level);

  /// <summary>Returns a string representation of this instance.</summary>
  /// <returns>A `System.String` containing the `System.Net.Cache.RequestCachePolicy.Level` for this instance.</returns>
  public string ToString();
}
