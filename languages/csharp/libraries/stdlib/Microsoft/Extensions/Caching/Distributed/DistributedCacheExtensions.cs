using Microsoft.Extensions.Caching.Distributed;

/// <summary>Extension methods for setting data in an `Microsoft.Extensions.Caching.Distributed.IDistributedCache`.</summary>
public class DistributedCacheExtensions {

  /// <summary>Gets a string from the specified cache with the specified key.</summary>
  /// <param name="cache">The cache in which to store the data.</param>
  /// <param name="key">The key to get the stored data for.</param>
  /// <returns>The string value from the stored cache key.</returns>
  public static string GetString(IDistributedCache cache, string key);

  /// <summary>Asynchronously gets a string from the specified cache with the specified key.</summary>
  /// <param name="cache">The cache in which to store the data.</param>
  /// <param name="key">The key to get the stored data for.</param>
  /// <param name="token">Optional. A `System.Threading.CancellationToken` to cancel the operation.</param>
  /// <returns>A task that gets the string value from the stored cache key.</returns>
  public static Task<string> GetStringAsync(IDistributedCache cache, string key, CancellationToken token = default);

  /// <summary>Sets a sequence of bytes in the specified cache with the specified key.</summary>
  /// <param name="cache">The cache in which to store the data.</param>
  /// <param name="key">The key to store the data in.</param>
  /// <param name="value">The data to store in the cache.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `value` is null.</exception>
  public static void Set(IDistributedCache cache, string key, byte[] value);

  /// <summary>Asynchronously sets a sequence of bytes in the specified cache with the specified key.</summary>
  /// <param name="cache">The cache in which to store the data.</param>
  /// <param name="key">The key to store the data in.</param>
  /// <param name="value">The data to store in the cache.</param>
  /// <param name="token">Optional. A `System.Threading.CancellationToken` to cancel the operation.</param>
  /// <returns>A task that represents the asynchronous set operation.</returns>
  /// <exception cref="T:System.ArgumentNullException">`key` or `value` is null.</exception>
  public static Task SetAsync(IDistributedCache cache, string key, byte[] value, CancellationToken token = default);

  /// <summary>Sets a string in the specified cache with the specified key.</summary>
  /// <param name="cache">The cache in which to store the data.</param>
  /// <param name="key">The key to store the data in.</param>
  /// <param name="value">The data to store in the cache.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `value` is null.</exception>
  public static void SetString(IDistributedCache cache, string key, string value);

  /// <summary>Sets a string in the specified cache with the specified key.</summary>
  /// <param name="cache">The cache in which to store the data.</param>
  /// <param name="key">The key to store the data in.</param>
  /// <param name="value">The data to store in the cache.</param>
  /// <param name="options">The cache options for the entry.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `value` is null.</exception>
  public static void SetString(IDistributedCache cache, string key, string value, DistributedCacheEntryOptions options);

  /// <summary>Asynchronously sets a string in the specified cache with the specified key.</summary>
  /// <param name="cache">The cache in which to store the data.</param>
  /// <param name="key">The key to store the data in.</param>
  /// <param name="value">The data to store in the cache.</param>
  /// <param name="options">The cache options for the entry.</param>
  /// <param name="token">Optional. A `System.Threading.CancellationToken` to cancel the operation.</param>
  /// <returns>A task that represents the asynchronous set operation.</returns>
  /// <exception cref="T:System.ArgumentNullException">`key` or `value` is null.</exception>
  public static Task SetStringAsync(IDistributedCache cache, string key, string value, DistributedCacheEntryOptions options, CancellationToken token = default);

  /// <summary>Asynchronously sets a string in the specified cache with the specified key.</summary>
  /// <param name="cache">The cache in which to store the data.</param>
  /// <param name="key">The key to store the data in.</param>
  /// <param name="value">The data to store in the cache.</param>
  /// <param name="token">Optional. A `System.Threading.CancellationToken` to cancel the operation.</param>
  /// <returns>A task that represents the asynchronous set operation.</returns>
  /// <exception cref="T:System.ArgumentNullException">`key` or `value` is null.</exception>
  public static Task SetStringAsync(IDistributedCache cache, string key, string value, CancellationToken token = default);
}
