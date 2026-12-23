using Microsoft.Extensions.Caching.Distributed;

/// <summary>Provides the cache options for an entry in `Microsoft.Extensions.Caching.Distributed.IDistributedCache`.</summary>
public class DistributedCacheEntryOptions {

  /// <summary>Gets or sets an absolute expiration date for the cache entry.</summary>
  public Nullable<DateTimeOffset> AbsoluteExpiration { get; set; }

  /// <summary>Gets or sets an absolute expiration time, relative to now.</summary>
  public Nullable<TimeSpan> AbsoluteExpirationRelativeToNow { get; set; }

  /// <summary>Gets or sets how long a cache entry can be inactive (for example, not accessed) before it will be removed. This will not extend the entry lifetime beyond the absolute expiration (if set).</summary>
  public Nullable<TimeSpan> SlidingExpiration { get; set; }

  /// <summary>Call `new DistributedCacheEntryOptions()`.</summary>
  public DistributedCacheEntryOptions();
}
