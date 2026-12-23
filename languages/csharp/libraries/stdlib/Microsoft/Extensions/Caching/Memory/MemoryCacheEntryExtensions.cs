using Microsoft.Extensions.Caching.Memory;

/// <summary>Provide extensions methods for `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` operations.</summary>
public class MemoryCacheEntryExtensions {

  /// <summary>Expires the cache entry if the given `Microsoft.Extensions.Primitives.IChangeToken` expires.</summary>
  /// <param name="options">The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions`.</param>
  /// <param name="expirationToken">The `Microsoft.Extensions.Primitives.IChangeToken` that causes the cache entry to expire.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` so that additional calls can be chained.</returns>
  public static MemoryCacheEntryOptions AddExpirationToken(MemoryCacheEntryOptions options, IChangeToken expirationToken);

  /// <summary>Fires the given callback after the cache entry is evicted from the cache.</summary>
  /// <param name="options">The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions`.</param>
  /// <param name="callback">The callback to register for calling after an entry is evicted.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` so that additional calls can be chained.</returns>
  public static MemoryCacheEntryOptions RegisterPostEvictionCallback(MemoryCacheEntryOptions options, PostEvictionDelegate callback);

  /// <summary>Fires the given callback after the cache entry is evicted from the cache.</summary>
  /// <param name="options">The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions`.</param>
  /// <param name="callback">The callback to register for calling after an entry is evicted.</param>
  /// <param name="state">The state to pass to the callback.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` so that additional calls can be chained.</returns>
  public static MemoryCacheEntryOptions RegisterPostEvictionCallback(MemoryCacheEntryOptions options, PostEvictionDelegate callback, object state);

  /// <summary>Sets an absolute expiration date for the cache entry.</summary>
  /// <param name="options">The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions`.</param>
  /// <param name="absolute">The expiration time, in absolute terms.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` so that additional calls can be chained.</returns>
  public static MemoryCacheEntryOptions SetAbsoluteExpiration(MemoryCacheEntryOptions options, DateTimeOffset absolute);

  /// <summary>Sets an absolute expiration time, relative to now.</summary>
  /// <param name="options">The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions`.</param>
  /// <param name="relative">The expiration time, relative to now.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` so that additional calls can be chained.</returns>
  public static MemoryCacheEntryOptions SetAbsoluteExpiration(MemoryCacheEntryOptions options, TimeSpan relative);

  /// <summary>Sets the priority for keeping the cache entry in the cache during a memory pressure tokened cleanup.</summary>
  /// <param name="options">The option on which to set the priority.</param>
  /// <param name="priority">The `Microsoft.Extensions.Caching.Memory.CacheItemPriority` to set on the option.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` so that additional calls can be chained.</returns>
  public static MemoryCacheEntryOptions SetPriority(MemoryCacheEntryOptions options, CacheItemPriority priority);

  /// <summary>Sets the size of the cache entry value.</summary>
  /// <param name="options">The options to set the entry size on.</param>
  /// <param name="size">The size to set on the `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions`.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` so that additional calls can be chained.</returns>
  public static MemoryCacheEntryOptions SetSize(MemoryCacheEntryOptions options, long size);

  /// <summary>Sets how long the cache entry can be inactive (e.g. not accessed) before it will be removed. This will not extend the entry lifetime beyond the absolute expiration (if set).</summary>
  /// <param name="options">The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions`.</param>
  /// <param name="offset">The sliding expiration time.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` so that additional calls can be chained.</returns>
  public static MemoryCacheEntryOptions SetSlidingExpiration(MemoryCacheEntryOptions options, TimeSpan offset);
}
