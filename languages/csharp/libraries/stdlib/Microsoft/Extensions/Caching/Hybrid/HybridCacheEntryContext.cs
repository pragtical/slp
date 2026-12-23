using Microsoft.Extensions.Caching.Hybrid;

/// <summary>Provides a mutable view of the cache entry options in effect for a single `Microsoft.Extensions.Caching.Hybrid.HybridCache` operation, supplied to a factory callback so that it can adjust those options based on the result of the data fetch.</summary>
public class HybridCacheEntryContext {

  /// <summary>Gets or sets the overall cache duration of this entry, passed to the backend distributed cache.</summary>
  public Nullable<TimeSpan> Expiration { get; set; }

  /// <summary>Gets or sets the expiration for the local (in-process) cache entry.</summary>
  public Nullable<TimeSpan> LocalCacheExpiration { get; set; }

  /// <summary>Gets or sets additional flags that apply to the requested operation.</summary>
  public Nullable<HybridCacheEntryFlags> Flags { get; set; }

  /// <summary>Gets or sets the size to assign to entries in the local (in-process) cache.</summary>
  public Nullable<long> LocalSize { get; set; }

  /// <summary>Gets a value that increments whenever a property on this instance is changed.</summary>
  public int Revision { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Caching.Hybrid.HybridCacheEntryContext` class, seeding its values from the supplied options.</summary>
  /// <param name="options">The options to seed the context from, or `null` to start with unset values. This is typically the effective options for the operation, so that the factory callback observes the current values.</param>
  public HybridCacheEntryContext(HybridCacheEntryOptions options);
}
