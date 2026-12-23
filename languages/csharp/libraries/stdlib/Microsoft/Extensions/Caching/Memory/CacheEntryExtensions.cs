using Microsoft.Extensions.Caching.Memory;

/// <summary>Provides extensions methods for `Microsoft.Extensions.Caching.Memory.ICacheEntry` operations.</summary>
public class CacheEntryExtensions {

  /// <summary>Expires the cache entry if the given `Microsoft.Extensions.Primitives.IChangeToken` expires.</summary>
  /// <param name="entry">The `Microsoft.Extensions.Caching.Memory.ICacheEntry`.</param>
  /// <param name="expirationToken">The `Microsoft.Extensions.Primitives.IChangeToken` that causes the cache entry to expire.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry AddExpirationToken(ICacheEntry entry, IChangeToken expirationToken);

  /// <summary>Fires the given callback after the cache entry is evicted from the cache.</summary>
  /// <param name="entry">The `Microsoft.Extensions.Caching.Memory.ICacheEntry`.</param>
  /// <param name="callback">The callback to run after the entry is evicted.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry RegisterPostEvictionCallback(ICacheEntry entry, PostEvictionDelegate callback);

  /// <summary>Fires the given callback after the cache entry is evicted from the cache.</summary>
  /// <param name="entry">The `Microsoft.Extensions.Caching.Memory.ICacheEntry`.</param>
  /// <param name="callback">The callback to run after the entry is evicted.</param>
  /// <param name="state">The state to pass to the post-eviction callback.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry RegisterPostEvictionCallback(ICacheEntry entry, PostEvictionDelegate callback, object state);

  /// <summary>Sets an absolute expiration date for the cache entry.</summary>
  /// <param name="entry">The `Microsoft.Extensions.Caching.Memory.ICacheEntry`.</param>
  /// <param name="absolute">A `System.DateTimeOffset` representing the expiration time in absolute terms.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry SetAbsoluteExpiration(ICacheEntry entry, DateTimeOffset absolute);

  /// <summary>Sets an absolute expiration time, relative to now.</summary>
  /// <param name="entry">The `Microsoft.Extensions.Caching.Memory.ICacheEntry`.</param>
  /// <param name="relative">The `System.TimeSpan` representing the expiration time relative to now.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry SetAbsoluteExpiration(ICacheEntry entry, TimeSpan relative);

  /// <summary>Applies the values of an existing `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` to the entry.</summary>
  /// <param name="entry">The `Microsoft.Extensions.Caching.Memory.ICacheEntry`.</param>
  /// <param name="options">Set the values of these options on the `entry`.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry SetOptions(ICacheEntry entry, MemoryCacheEntryOptions options);

  /// <summary>Sets the priority for keeping the cache entry in the cache during a memory pressure tokened cleanup.</summary>
  /// <param name="entry">The entry to set the priority for.</param>
  /// <param name="priority">The `Microsoft.Extensions.Caching.Memory.CacheItemPriority` to set on the entry.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry SetPriority(ICacheEntry entry, CacheItemPriority priority);

  /// <summary>Sets the size of the cache entry value.</summary>
  /// <param name="entry">The `Microsoft.Extensions.Caching.Memory.ICacheEntry`.</param>
  /// <param name="size">The size to set on the `entry`.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry SetSize(ICacheEntry entry, long size);

  /// <summary>Sets how long the cache entry can be inactive (for example, not accessed) before it will be removed. This method does not extend the entry lifetime beyond the absolute expiration (if set).</summary>
  /// <param name="entry">The `Microsoft.Extensions.Caching.Memory.ICacheEntry`.</param>
  /// <param name="offset">A `System.TimeSpan` representing a sliding expiration.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry SetSlidingExpiration(ICacheEntry entry, TimeSpan offset);

  /// <summary>Sets the value of the cache entry.</summary>
  /// <param name="entry">The `Microsoft.Extensions.Caching.Memory.ICacheEntry`.</param>
  /// <param name="value">The value to set on the `entry`.</param>
  /// <returns>The `Microsoft.Extensions.Caching.Memory.ICacheEntry` for chaining.</returns>
  public static ICacheEntry SetValue(ICacheEntry entry, object value);
}
