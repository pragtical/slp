using Microsoft.Extensions.Caching.Memory;

/// <summary>Holds a snapshot of statistics for a memory cache.</summary>
public class MemoryCacheStatistics {

  /// <summary>Gets the number of `Microsoft.Extensions.Caching.Memory.ICacheEntry` instances currently in the memory cache.</summary>
  public long CurrentEntryCount { get; set; }

  /// <summary>Gets an estimated sum of all the `Microsoft.Extensions.Caching.Memory.ICacheEntry.Size` values currently in the memory cache.</summary>
  /// <returns>Returns `null` if size isn't being tracked. The common MemoryCache implementation tracks size whenever a SizeLimit is set on the cache.</returns>
  public Nullable<long> CurrentEstimatedSize { get; set; }

  /// <summary>Gets the total number of cache hits.</summary>
  public long TotalHits { get; set; }

  /// <summary>Gets the total number of cache misses.</summary>
  public long TotalMisses { get; set; }

  /// <summary>Gets the total number of cache evictions.</summary>
  public long TotalEvictions { get; set; }

  /// <summary>Initializes an instance of MemoryCacheStatistics.</summary>
  public MemoryCacheStatistics();
}
