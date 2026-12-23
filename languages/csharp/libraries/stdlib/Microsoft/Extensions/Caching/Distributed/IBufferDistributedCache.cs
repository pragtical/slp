using Microsoft.Extensions.Caching.Distributed;

/// <summary>Represents a distributed cache of serialized values, with support for low allocation data transfer.</summary>
public interface IBufferDistributedCache {

  /// <summary>Attempts to retrieve an existing cache item.</summary>
  /// <param name="key">The unique key for the cache item.</param>
  /// <param name="destination">The target to write the cache contents on success.</param>
  /// <returns>`true` if the cache item is found, `false` otherwise.</returns>
  public bool TryGet(string key, IBufferWriter<byte> destination);

  /// <summary>Asynchronously attempts to retrieve an existing cache entry.</summary>
  /// <param name="key">The unique key for the cache entry.</param>
  /// <param name="destination">The target to write the cache contents on success.</param>
  /// <param name="token">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>`true` if the cache entry is found, `false` otherwise.</returns>
  public ValueTask<bool> TryGetAsync(string key, IBufferWriter<byte> destination, CancellationToken token = default);

  /// <summary>Sets or overwrites a cache item.</summary>
  /// <param name="key">The key of the entry to create.</param>
  /// <param name="value">The value for this cache entry.</param>
  /// <param name="options">The cache options for the entry.</param>
  public void Set(string key, ReadOnlySequence<byte> value, DistributedCacheEntryOptions options);

  /// <summary>Asynchronously sets or overwrites a cache entry.</summary>
  /// <param name="key">The key of the entry to create.</param>
  /// <param name="value">The value for this cache entry.</param>
  /// <param name="options">The cache options for the value.</param>
  /// <param name="token">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  public ValueTask SetAsync(string key, ReadOnlySequence<byte> value, DistributedCacheEntryOptions options, CancellationToken token = default);
}
