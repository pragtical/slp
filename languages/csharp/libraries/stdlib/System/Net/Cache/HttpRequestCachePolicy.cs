using System.Net.Cache;

/// <summary>Defines an application's caching requirements for resources obtained by using `System.Net.HttpWebRequest` objects.</summary>
public class HttpRequestCachePolicy : RequestCachePolicy {

  /// <summary>Gets the cache synchronization date for this instance.</summary>
  /// <returns>A `System.DateTime` value set to the date specified when this instance was created. If no date was specified, this property's value is `System.DateTime.MinValue`.</returns>
  public DateTime CacheSyncDate { get; }

  /// <summary>Gets the `System.Net.Cache.HttpRequestCacheLevel` value that was specified when this instance was created.</summary>
  /// <returns>A `System.Net.Cache.HttpRequestCacheLevel` value that specifies the cache behavior for resources that were obtained using `System.Net.HttpWebRequest` objects.</returns>
  public HttpRequestCacheLevel Level { get; }

  /// <summary>Gets the maximum age permitted for a resource returned from the cache.</summary>
  /// <returns>A `System.TimeSpan` value that is set to the maximum age value specified when this instance was created. If no date was specified, this property's value is `System.DateTime.MinValue`.</returns>
  public TimeSpan MaxAge { get; }

  /// <summary>Gets the maximum staleness value that is permitted for a resource returned from the cache.</summary>
  /// <returns>A `System.TimeSpan` value that is set to the maximum staleness value specified when this instance was created. If no date was specified, this property's value is `System.DateTime.MinValue`.</returns>
  public TimeSpan MaxStale { get; }

  /// <summary>Gets the minimum freshness that is permitted for a resource returned from the cache.</summary>
  /// <returns>A `System.TimeSpan` value that specifies the minimum freshness specified when this instance was created. If no date was specified, this property's value is `System.DateTime.MinValue`.</returns>
  public TimeSpan MinFresh { get; }

  /// <summary>Initializes a new instance of the `System.Net.Cache.HttpRequestCachePolicy` class.</summary>
  public HttpRequestCachePolicy();

  /// <summary>Initializes a new instance of the `System.Net.Cache.HttpRequestCachePolicy` class using the specified cache synchronization date.</summary>
  /// <param name="cacheSyncDate">A `System.DateTime` object that specifies the time when resources stored in the cache must be revalidated.</param>
  public HttpRequestCachePolicy(DateTime cacheSyncDate);

  /// <summary>Initializes a new instance of the `System.Net.Cache.HttpRequestCachePolicy` class using the specified age control and time values.</summary>
  /// <param name="cacheAgeControl">One of the following `System.Net.Cache.HttpCacheAgeControl` enumeration values: `System.Net.Cache.HttpCacheAgeControl.MaxAge`, `System.Net.Cache.HttpCacheAgeControl.MaxStale`, or `System.Net.Cache.HttpCacheAgeControl.MinFresh`.</param>
  /// <param name="ageOrFreshOrStale">A `System.TimeSpan` value that specifies an amount of time.</param>
  /// <exception cref="T:System.ArgumentException">The value specified for the `cacheAgeControl` parameter cannot be used with this constructor.</exception>
  public HttpRequestCachePolicy(HttpCacheAgeControl cacheAgeControl, TimeSpan ageOrFreshOrStale);

  /// <summary>Initializes a new instance of the `System.Net.Cache.HttpRequestCachePolicy` class using the specified maximum age, age control value, and time value.</summary>
  /// <param name="cacheAgeControl">An `System.Net.Cache.HttpCacheAgeControl` value.</param>
  /// <param name="maxAge">A `System.TimeSpan` value that specifies the maximum age for resources.</param>
  /// <param name="freshOrStale">A `System.TimeSpan` value that specifies an amount of time.</param>
  /// <exception cref="T:System.ArgumentException">The value specified for the `cacheAgeControl` parameter is not valid.</exception>
  public HttpRequestCachePolicy(HttpCacheAgeControl cacheAgeControl, TimeSpan maxAge, TimeSpan freshOrStale);

  /// <summary>Initializes a new instance of the `System.Net.Cache.HttpRequestCachePolicy` class using the specified maximum age, age control value, time value, and cache synchronization date.</summary>
  /// <param name="cacheAgeControl">An `System.Net.Cache.HttpCacheAgeControl` value.</param>
  /// <param name="maxAge">A `System.TimeSpan` value that specifies the maximum age for resources.</param>
  /// <param name="freshOrStale">A `System.TimeSpan` value that specifies an amount of time.</param>
  /// <param name="cacheSyncDate">A `System.DateTime` object that specifies the time when resources stored in the cache must be revalidated.</param>
  public HttpRequestCachePolicy(HttpCacheAgeControl cacheAgeControl, TimeSpan maxAge, TimeSpan freshOrStale, DateTime cacheSyncDate);

  /// <summary>Initializes a new instance of the `System.Net.Cache.HttpRequestCachePolicy` class using the specified cache policy.</summary>
  /// <param name="level">An `System.Net.Cache.HttpRequestCacheLevel` value.</param>
  public HttpRequestCachePolicy(HttpRequestCacheLevel level);

  /// <summary>Returns a string representation of this instance.</summary>
  /// <returns>A `System.String` value that contains the property values for this instance.</returns>
  public string ToString();
}
