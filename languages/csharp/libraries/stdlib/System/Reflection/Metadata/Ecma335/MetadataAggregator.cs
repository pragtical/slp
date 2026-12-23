using System.Reflection.Metadata.Ecma335;

/// <summary>Use `MetadataAggregator` from `System.Reflection.Metadata.Ecma335.MetadataAggregator`.</summary>
public class MetadataAggregator {

  /// <summary>Call `new MetadataAggregator(baseTableRowCounts, baseHeapSizes, deltaReaders)`.</summary>
  public MetadataAggregator(IReadOnlyList<int> baseTableRowCounts, IReadOnlyList<int> baseHeapSizes, IReadOnlyList<MetadataReader> deltaReaders);

  /// <summary>Call `new MetadataAggregator(baseReader, deltaReaders)`.</summary>
  public MetadataAggregator(MetadataReader baseReader, IReadOnlyList<MetadataReader> deltaReaders);

  /// <summary>Calculates the handle of the entity within the metadata generation it is defined in, given a handle of an entity in an aggregate metadata.</summary>
  /// <param name="handle">Handle of an entity in an aggregate metadata.</param>
  /// <param name="generation">The generation the entity is defined in.</param>
  /// <returns>Handle of the entity within the metadata `generation`.</returns>
  public Handle GetGenerationHandle(Handle handle, out int generation);
}
