using System.Collections.Concurrent;

/// <summary>Represents a particular manner of splitting an orderable data source into multiple partitions.</summary>
public class OrderablePartitioner<TSource> : Partitioner<TSource> {

  /// <summary>Gets whether order keys are normalized.</summary>
  /// <returns>`true` if the keys are normalized; otherwise, `false`.</returns>
  public bool KeysNormalized { get; }

  /// <summary>Gets whether elements in an earlier partition always come before elements in a later partition.</summary>
  /// <returns>`true` if the elements in an earlier partition always come before elements in a later partition; otherwise, `false`.</returns>
  public bool KeysOrderedAcrossPartitions { get; }

  /// <summary>Gets whether elements in each partition are yielded in the order of increasing keys.</summary>
  /// <returns>`true` if the elements in each partition are yielded in the order of increasing keys; otherwise, `false`.</returns>
  public bool KeysOrderedInEachPartition { get; }

  /// <summary>Creates an object that can partition the underlying collection into a variable number of partitions.</summary>
  /// <exception cref="T:System.NotSupportedException">Dynamic partitioning is not supported by the base class. It must be implemented in derived classes.</exception>
  /// <returns>An object that can create partitions over the underlying data source.</returns>
  public IEnumerable<TSource> GetDynamicPartitions();

  /// <summary>Creates an object that can partition the underlying collection into a variable number of partitions.</summary>
  /// <exception cref="T:System.NotSupportedException">Dynamic partitioning is not supported by this partitioner.</exception>
  /// <returns>An object that can create partitions over the underlying data source.</returns>
  public IEnumerable<KeyValuePair<long,TSource>> GetOrderableDynamicPartitions();

  /// <summary>Partitions the underlying collection into the specified number of orderable partitions.</summary>
  /// <param name="partitionCount">The number of partitions to create.</param>
  /// <returns>A list containing `partitionCount` enumerators.</returns>
  public IList<IEnumerator<KeyValuePair<long,TSource>>> GetOrderablePartitions(int partitionCount);

  /// <summary>Partitions the underlying collection into the given number of ordered partitions.</summary>
  /// <param name="partitionCount">The number of partitions to create.</param>
  /// <returns>A list containing `partitionCount` enumerators.</returns>
  public IList<IEnumerator<TSource>> GetPartitions(int partitionCount);
}
