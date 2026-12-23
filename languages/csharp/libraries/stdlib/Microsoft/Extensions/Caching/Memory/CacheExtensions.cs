using Microsoft.Extensions.Caching.Memory;

/// <summary>Provides extensions methods for `Microsoft.Extensions.Caching.Memory.IMemoryCache` operations.</summary>
public class CacheExtensions {

  /// <summary>Gets the value associated with this key if present.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the value to get.</param>
  /// <returns>The value associated with this key, or `null` if the key is not present.</returns>
  public static object Get(IMemoryCache cache, object key);

  /// <summary>Asynchronously gets the value associated with this key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">The factory task that creates the value associated with this key if the key does not exist in the cache.</param>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TItem> GetOrCreateAsync<TItem>(IMemoryCache cache, object key, Func<ICacheEntry,Task<TItem>> factory);

  /// <summary>Asynchronously gets the value associated with this key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">The factory task that creates the value associated with this key if the key does not exist in the cache.</param>
  /// <param name="createOptions">The options to be applied to the `Microsoft.Extensions.Caching.Memory.ICacheEntry` if the key does not exist in the cache.</param>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TItem> GetOrCreateAsync<TItem>(IMemoryCache cache, object key, Func<ICacheEntry,Task<TItem>> factory, MemoryCacheEntryOptions createOptions);

  /// <summary>Gets the value associated with this key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">The factory that creates the value associated with this key if the key does not exist in the cache.</param>
  /// <returns>The value associated with this key.</returns>
  public static TItem GetOrCreate<TItem>(IMemoryCache cache, object key, Func<ICacheEntry,TItem> factory);

  /// <summary>Gets the value associated with this key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">The factory that creates the value associated with this key if the key does not exist in the cache.</param>
  /// <param name="createOptions">The options to be applied to the `Microsoft.Extensions.Caching.Memory.ICacheEntry` if the key does not exist in the cache.</param>
  /// <returns>The value associated with this key.</returns>
  public static TItem GetOrCreate<TItem>(IMemoryCache cache, object key, Func<ICacheEntry,TItem> factory, MemoryCacheEntryOptions createOptions);

  /// <summary>Gets the value associated with this key if present.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the value to get.</param>
  /// <returns>The value associated with this key, or `default(TItem)` if the key is not present.</returns>
  public static TItem Get<TItem>(IMemoryCache cache, object key);

  /// <summary>Associate a value with a key in the `Microsoft.Extensions.Caching.Memory.IMemoryCache`.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the entry to set.</param>
  /// <param name="value">The value to associate with the key.</param>
  /// <returns>The value that was set.</returns>
  public static TItem Set<TItem>(IMemoryCache cache, object key, TItem value);

  /// <summary>Sets a cache entry with the given key and value and apply the values of an existing `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` to the created entry.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the entry to set.</param>
  /// <param name="value">The value to associate with the key.</param>
  /// <param name="options">The existing `Microsoft.Extensions.Caching.Memory.MemoryCacheEntryOptions` instance to apply to the new entry.</param>
  /// <returns>The value that was set.</returns>
  public static TItem Set<TItem>(IMemoryCache cache, object key, TItem value, MemoryCacheEntryOptions options);

  /// <summary>Sets a cache entry with the given key and value that will expire when `Microsoft.Extensions.Primitives.IChangeToken` expires.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the entry to set.</param>
  /// <param name="value">The value to associate with the key.</param>
  /// <param name="expirationToken">The `Microsoft.Extensions.Primitives.IChangeToken` that causes the cache entry to expire.</param>
  /// <returns>The value that was set.</returns>
  public static TItem Set<TItem>(IMemoryCache cache, object key, TItem value, IChangeToken expirationToken);

  /// <summary>Sets a cache entry with the given key and value that will expire in the given duration.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the entry to set.</param>
  /// <param name="value">The value to associate with the key.</param>
  /// <param name="absoluteExpiration">The point in time at which the cache entry will expire.</param>
  /// <returns>The value that was set.</returns>
  public static TItem Set<TItem>(IMemoryCache cache, object key, TItem value, DateTimeOffset absoluteExpiration);

  /// <summary>Sets a cache entry with the given key and value that will expire in the given duration from now.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the entry to set.</param>
  /// <param name="value">The value to associate with the key.</param>
  /// <param name="absoluteExpirationRelativeToNow">The duration from now after which the cache entry will expire.</param>
  /// <returns>The value that was set.</returns>
  public static TItem Set<TItem>(IMemoryCache cache, object key, TItem value, TimeSpan absoluteExpirationRelativeToNow);

  /// <summary>Tries to get the value associated with the given key.</summary>
  /// <param name="cache">The `Microsoft.Extensions.Caching.Memory.IMemoryCache` instance this method extends.</param>
  /// <param name="key">The key of the value to get.</param>
  /// <param name="value">The value associated with the given key.</param>
  /// <returns>`true` if the key was found; `false` otherwise.</returns>
  public static bool TryGetValue<TItem>(IMemoryCache cache, object key, out TItem value);
}
