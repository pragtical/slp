using Microsoft.Extensions.Caching.Memory;

/// <summary>Represents an entry in the `Microsoft.Extensions.Caching.Memory.IMemoryCache` implementation. When Disposed, is committed to the cache.</summary>
public interface ICacheEntry {

  /// <summary>Gets or sets an absolute expiration date for the cache entry.</summary>
  public Nullable<DateTimeOffset> AbsoluteExpiration { get; set; }

  /// <summary>Gets or sets an absolute expiration time, relative to now.</summary>
  public Nullable<TimeSpan> AbsoluteExpirationRelativeToNow { get; set; }

  /// <summary>Gets the `Microsoft.Extensions.Primitives.IChangeToken` instances which cause the cache entry to expire.</summary>
  public IList<IChangeToken> ExpirationTokens { get; }

  /// <summary>Gets the key of the cache entry.</summary>
  public object Key { get; }

  /// <summary>Gets or sets the callbacks will be fired after the cache entry is evicted from the cache.</summary>
  public IList<PostEvictionCallbackRegistration> PostEvictionCallbacks { get; }

  /// <summary>Gets or sets the priority for keeping the cache entry in the cache during a cleanup. The default is `Microsoft.Extensions.Caching.Memory.CacheItemPriority.Normal`.</summary>
  public CacheItemPriority Priority { get; set; }

  /// <summary>Gets or set the size of the cache entry value.</summary>
  public Nullable<long> Size { get; set; }

  /// <summary>Gets or sets how long a cache entry can be inactive (e.g. not accessed) before it will be removed. This will not extend the entry lifetime beyond the absolute expiration (if set).</summary>
  public Nullable<TimeSpan> SlidingExpiration { get; set; }

  /// <summary>Gets or set the value of the cache entry.</summary>
  public object Value { get; set; }
}
