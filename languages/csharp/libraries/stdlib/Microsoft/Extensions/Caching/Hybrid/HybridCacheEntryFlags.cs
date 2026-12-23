using Microsoft.Extensions.Caching.Hybrid;

/// <summary>Additional flags that apply to a `Microsoft.Extensions.Caching.Hybrid.HybridCache` operation.</summary>
public enum HybridCacheEntryFlags {

  /// <summary>No additional flags.</summary>
  None,

  /// <summary>Disables reading from the local in-process cache.</summary>
  DisableLocalCacheRead,

  /// <summary>Disables writing to the local in-process cache.</summary>
  DisableLocalCacheWrite,

  /// <summary>Disables both reading from and writing to the local in-process cache.</summary>
  DisableLocalCache,

  /// <summary>Disables reading from the secondary distributed cache.</summary>
  DisableDistributedCacheRead,

  /// <summary>Disables writing to the secondary distributed cache.</summary>
  DisableDistributedCacheWrite,

  /// <summary>Disables both reading from and writing to the secondary distributed cache.</summary>
  DisableDistributedCache,

  /// <summary>Only fetches the value from cache; does not attempt to access the underlying data store.</summary>
  DisableUnderlyingData,

  /// <summary>Disables compression for this payload.</summary>
  DisableCompression,
}
