using Microsoft.Extensions.Caching.Distributed;

/// <summary>Provides extension methods for `Microsoft.Extensions.Caching.Distributed.DistributedCacheEntryOptions` operations.</summary>
public class DistributedCacheEntryExtensions {

  /// <summary>Sets an absolute expiration date for the cache entry.</summary>
  /// <param name="options">The options to be operated on.</param>
  /// <param name="absolute">The expiration time, in absolute terms.</param>
  public static DistributedCacheEntryOptions SetAbsoluteExpiration(DistributedCacheEntryOptions options, DateTimeOffset absolute);

  /// <summary>Sets an absolute expiration time, relative to now.</summary>
  /// <param name="options">The options to be operated on.</param>
  /// <param name="relative">The expiration time, relative to now.</param>
  public static DistributedCacheEntryOptions SetAbsoluteExpiration(DistributedCacheEntryOptions options, TimeSpan relative);

  /// <summary>Sets how long the cache entry can be inactive (for example, not accessed) before it will be removed. This will not extend the entry lifetime beyond the absolute expiration (if set).</summary>
  /// <param name="options">The options to be operated on.</param>
  /// <param name="offset">The sliding expiration time.</param>
  public static DistributedCacheEntryOptions SetSlidingExpiration(DistributedCacheEntryOptions options, TimeSpan offset);
}
