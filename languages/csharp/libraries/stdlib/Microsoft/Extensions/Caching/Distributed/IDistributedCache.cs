using Microsoft.Extensions.Caching.Distributed;

/// <summary>Represents a distributed cache of serialized values.</summary>
public interface IDistributedCache {

  /// <summary>Gets a value with the given key.</summary>
  /// <param name="key">A string identifying the requested value.</param>
  /// <returns>The located value or null.</returns>
  public byte[] Get(string key);

  /// <summary>Gets a value with the given key.</summary>
  /// <param name="key">A string identifying the requested value.</param>
  /// <param name="token">Optional. The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The `System.Threading.Tasks.Task` that represents the asynchronous operation, containing the located value or null.</returns>
  public Task<byte[]> GetAsync(string key, CancellationToken token = default);

  /// <summary>Refreshes a value in the cache based on its key, resetting its sliding expiration timeout (if any).</summary>
  /// <param name="key">A string identifying the requested value.</param>
  public void Refresh(string key);

  /// <summary>Refreshes a value in the cache based on its key, resetting its sliding expiration timeout (if any).</summary>
  /// <param name="key">A string identifying the requested value.</param>
  /// <param name="token">Optional. The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task RefreshAsync(string key, CancellationToken token = default);

  /// <summary>Removes the value with the given key.</summary>
  /// <param name="key">A string identifying the requested value.</param>
  public void Remove(string key);

  /// <summary>Removes the value with the given key.</summary>
  /// <param name="key">A string identifying the requested value.</param>
  /// <param name="token">Optional. The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task RemoveAsync(string key, CancellationToken token = default);

  /// <summary>Sets a value with the given key.</summary>
  /// <param name="key">A string identifying the requested value.</param>
  /// <param name="value">The value to set in the cache.</param>
  /// <param name="options">The cache options for the value.</param>
  public void Set(string key, byte[] value, DistributedCacheEntryOptions options);

  /// <summary>Sets the value with the given key.</summary>
  /// <param name="key">A string identifying the requested value.</param>
  /// <param name="value">The value to set in the cache.</param>
  /// <param name="options">The cache options for the value.</param>
  /// <param name="token">Optional. The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task SetAsync(string key, byte[] value, DistributedCacheEntryOptions options, CancellationToken token = default);
}
