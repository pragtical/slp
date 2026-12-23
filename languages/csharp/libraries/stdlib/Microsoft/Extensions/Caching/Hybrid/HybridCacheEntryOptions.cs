using Microsoft.Extensions.Caching.Hybrid;

/// <summary>Specifies additional options (for example, expiration) that apply to a `Microsoft.Extensions.Caching.Hybrid.HybridCache` operation. When options can be specified at multiple levels (for example, globally and per-call), the values are composed; the most granular non-null value is used, with null values being inherited. If no value is specified at any level, the implementation can choose a reasonable default.</summary>
public class HybridCacheEntryOptions {

  /// <summary>Gets or sets the overall cache duration of this entry, passed to the backend distributed cache.</summary>
  public Nullable<TimeSpan> Expiration { get; set; }

  /// <summary>Gets or sets the expiration for the local (in-process) cache entry.</summary>
  public Nullable<TimeSpan> LocalCacheExpiration { get; set; }

  /// <summary>Gets or sets additional flags that apply to the requested operation.</summary>
  public Nullable<HybridCacheEntryFlags> Flags { get; set; }

  /// <summary>Gets or sets the size to assign to entries in the local (in-process) cache.</summary>
  public Nullable<long> LocalSize { get; set; }

  /// <summary>Call `new HybridCacheEntryOptions()`.</summary>
  public HybridCacheEntryOptions();
}
