using Microsoft.Extensions.Caching.Hybrid;

/// <summary>Provides multi-tier caching services building on `Microsoft.Extensions.Caching.Distributed.IDistributedCache` backends.</summary>
public class HybridCache {

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache.</param>
  /// <param name="state">The state required for `factory`.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<TState,T>(string key, TState state, Func<TState,CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<T>(string key, Func<CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="state">The state required for `factory`.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache. The `Microsoft.Extensions.Caching.Hybrid.HybridCacheEntryContext` passed to the factory allows it to influence cache entry options based on the result.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<TState,T>(string key, TState state, Func<TState,HybridCacheEntryContext,CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache. The `Microsoft.Extensions.Caching.Hybrid.HybridCacheEntryContext` passed to the factory allows it to influence cache entry options based on the result.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<T>(string key, Func<HybridCacheEntryContext,CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously sets or overwrites the value associated with the key.</summary>
  /// <param name="key">The key of the entry to create.</param>
  /// <param name="value">The value to assign for this cache entry.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache entry.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  public ValueTask SetAsync<T>(string key, T value, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously removes the value associated with the key if it exists.</summary>
  public ValueTask RemoveAsync(string key, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously removes the value associated with the key if it exists.</summary>
  public ValueTask RemoveAsync(IEnumerable<string> keys, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously removes all values associated with the specified tags.</summary>
  public ValueTask RemoveByTagAsync(IEnumerable<string> tags, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously removes all values associated with the specified tag.</summary>
  public ValueTask RemoveByTagAsync(string tag, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<T>(ReadOnlySpan<char> key, Func<CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache.</param>
  /// <param name="state">The state required for `factory`.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<TState,T>(ReadOnlySpan<char> key, TState state, Func<TState,CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<T>(ref DefaultInterpolatedStringHandler key, Func<CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache.</param>
  /// <param name="state">The state required for `factory`.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<TState,T>(ref DefaultInterpolatedStringHandler key, TState state, Func<TState,CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache. The `Microsoft.Extensions.Caching.Hybrid.HybridCacheEntryContext` passed to the factory allows it to influence cache entry options based on the result.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<T>(ReadOnlySpan<char> key, Func<HybridCacheEntryContext,CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="state">The state required for `factory`.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache. The `Microsoft.Extensions.Caching.Hybrid.HybridCacheEntryContext` passed to the factory allows it to influence cache entry options based on the result.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<TState,T>(ReadOnlySpan<char> key, TState state, Func<TState,HybridCacheEntryContext,CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache. The `Microsoft.Extensions.Caching.Hybrid.HybridCacheEntryContext` passed to the factory allows it to influence cache entry options based on the result.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<T>(ref DefaultInterpolatedStringHandler key, Func<HybridCacheEntryContext,CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously gets the value associated with the key if it exists, or generates a new entry using the provided key and a value from the given factory if the key is not found.</summary>
  /// <param name="key">The key of the entry to look for or create.</param>
  /// <param name="state">The state required for `factory`.</param>
  /// <param name="factory">Provides the underlying data service if the data is not available in the cache. The `Microsoft.Extensions.Caching.Hybrid.HybridCacheEntryContext` passed to the factory allows it to influence cache entry options based on the result.</param>
  /// <param name="options">Additional options for this cache entry.</param>
  /// <param name="tags">The tags to associate with this cache item.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` used to propagate notifications that the operation should be canceled.</param>
  /// <returns>The data, either from cache or the underlying data service.</returns>
  public ValueTask<T> GetOrCreateAsync<TState,T>(ref DefaultInterpolatedStringHandler key, TState state, Func<TState,HybridCacheEntryContext,CancellationToken,ValueTask<T>> factory, HybridCacheEntryOptions options = default, IEnumerable<string> tags = default, CancellationToken cancellationToken = default);
}
