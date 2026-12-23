using System.Runtime;

/// <summary>Specifies the garbage collection settings for the current process.</summary>
public class GCSettings {

  /// <summary>Gets a value that indicates whether server garbage collection is enabled.</summary>
  /// <returns>`true` if server garbage collection is enabled; otherwise, `false`.</returns>
  public static bool IsServerGC { get; }

  /// <summary>Gets or sets a value that indicates whether a full blocking garbage collection compacts the large object heap (LOH).</summary>
  /// <returns>One of the enumeration values that indicates whether a full blocking garbage collection compacts the LOH.</returns>
  public static GCLargeObjectHeapCompactionMode LargeObjectHeapCompactionMode { get; set; }

  /// <summary>Gets or sets the current latency mode for garbage collection.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `System.Runtime.GCSettings.LatencyMode` property is being set to an invalid value. -or- The `System.Runtime.GCSettings.LatencyMode` property cannot be set to `System.Runtime.GCLatencyMode.NoGCRegion`.</exception>
  /// <returns>One of the enumeration values that specifies the latency mode.</returns>
  public static GCLatencyMode LatencyMode { get; set; }
}
