using System.Reflection.Metadata.Ecma335;

/// <summary>Provides information on sizes of various metadata structures.</summary>
public class MetadataSizes {

  /// <summary>External table row count.</summary>
  public ImmutableArray<int> ExternalRowCounts { get; }

  /// <summary>Exact (unaligned) heap sizes.</summary>
  public ImmutableArray<int> HeapSizes { get; }

  /// <summary>Table row counts.</summary>
  public ImmutableArray<int> RowCounts { get; }

  /// <summary>Returns aligned size of the specified heap.</summary>
  public int GetAlignedHeapSize(HeapIndex index);
}
