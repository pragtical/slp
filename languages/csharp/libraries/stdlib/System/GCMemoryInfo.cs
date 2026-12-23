using System;

/// <summary>Provides a set of APIs that can be used to retrieve garbage collection information.</summary>
public struct GCMemoryInfo {

  /// <summary>Gets a value that indicates if this is a compacting GC or not.</summary>
  /// <returns>`true` if this is a compacting GC; `false` otherwise.</returns>
  public bool Compacted { get; }

  /// <summary>Gets a value that indicates if this is a concurrent GC (background GC) or not.</summary>
  /// <returns>`true` if this is a concurrent GC (background GC); `false` otherwise.</returns>
  public bool Concurrent { get; }

  /// <summary>Gets the number of objects that are ready for finalization that this GC observed.</summary>
  /// <returns>The total number of objects observed by this GC that are ready for finalization.</returns>
  public long FinalizationPendingCount { get; }

  /// <summary>Gets the total fragmentation when the last garbage collection occurred.</summary>
  /// <returns>The total fragmentation when the last garbage collection occurred.</returns>
  public long FragmentedBytes { get; }

  /// <summary>Gets the generation this GC collected. Collecting a generation also collects younger generations.</summary>
  /// <returns>The generation this GC collected.</returns>
  public int Generation { get; }

  /// <summary>Gets the generation information for all generations.</summary>
  /// <returns>The generation information for all generations.</returns>
  public ReadOnlySpan<GCGenerationInfo> GenerationInfo { get; }

  /// <summary>Gets the total heap size when the last garbage collection occurred.</summary>
  /// <returns>The total heap size, in bytes, when the last garbage collection occurred.</returns>
  public long HeapSizeBytes { get; }

  /// <summary>Gets the high memory load threshold when the last garbage collection occurred.</summary>
  /// <returns>The high memory load threshold, in bytes, when the last garbage collection occurred.</returns>
  public long HighMemoryLoadThresholdBytes { get; }

  /// <summary>Gets the index of this GC.</summary>
  /// <returns>The index of this GC.</returns>
  public long Index { get; }

  /// <summary>Gets the physical memory load when the last garbage collection occurred.</summary>
  /// <returns>The physical memory load, in bytes, when the last garbage collection occurred.</returns>
  public long MemoryLoadBytes { get; }

  /// <summary>Gets the durations of the pauses when all managed threads are suspended.</summary>
  /// <returns>A timespan representing the pause durations.</returns>
  public ReadOnlySpan<TimeSpan> PauseDurations { get; }

  /// <summary>Gets the pause time percentage in the GC so far. If the pause time is 1.2%, this property's value is 1.2. The value is calculated by taking the sum of all GC pauses so far and dividing that by the total elapsed time of the process since the runtime was loaded. This running counter is updated at the end of each GC. It does not distinguish between `System.GCKind`. That is, at every GC, the calculated value is updated, and when you access this property, it gets the latest calculated value.</summary>
  /// <returns>The pause time percentage.</returns>
  public double PauseTimePercentage { get; }

  /// <summary>Gets the number of pinned objects this GC observed.</summary>
  /// <returns>The total number of pinned objects observed by this GC.</returns>
  public long PinnedObjectsCount { get; }

  /// <summary>Gets the promoted bytes for this GC.</summary>
  /// <returns>The number of promoted bytes for this GC.</returns>
  public long PromotedBytes { get; }

  /// <summary>Gets the total available memory for the garbage collector to use when the last garbage collection occurred.</summary>
  /// <returns>The total available memory, in bytes, for the garbage collector to use when the last garbage collection occurred.</returns>
  public long TotalAvailableMemoryBytes { get; }

  /// <summary>Gets the total committed bytes of the managed heap.</summary>
  /// <returns>The total committed bytes of the managed heap.</returns>
  public long TotalCommittedBytes { get; }
}
