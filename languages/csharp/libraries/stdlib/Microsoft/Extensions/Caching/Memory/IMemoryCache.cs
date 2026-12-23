using Microsoft.Extensions.Caching.Memory;

/// <summary>Represents a local in-memory cache whose values are not serialized.</summary>
public interface IMemoryCache {

  /// <summary>Create or overwrite an entry in the cache.</summary>
  /// <param name="key">An object identifying the entry.</param>
  /// <returns>The newly created `Microsoft.Extensions.Caching.Memory.ICacheEntry` instance.</returns>
  public ICacheEntry CreateEntry(object key);

  /// <summary>Removes the object associated with the given key.</summary>
  /// <param name="key">An object identifying the entry.</param>
  public void Remove(object key);

  /// <summary>Gets the item associated with this key if present.</summary>
  /// <param name="key">An object identifying the requested entry.</param>
  /// <param name="value">The located value or null.</param>
  /// <returns>True if the key was found.</returns>
  public bool TryGetValue(object key, out object value);

  /// <summary>Gets a snapshot of the cache statistics if available.</summary>
  /// <returns>An instance of `Microsoft.Extensions.Caching.Memory.MemoryCacheStatistics` containing a snapshot of the cache statistics.</returns>
  public MemoryCacheStatistics GetCurrentStatistics();
}
