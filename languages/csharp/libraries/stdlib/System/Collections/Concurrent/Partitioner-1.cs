using System.Collections.Concurrent;

/// <summary>Represents a particular manner of splitting a data source into multiple partitions.</summary>
public class Partitioner<TSource> {

  /// <summary>Gets whether additional partitions can be created dynamically.</summary>
  /// <returns>`true` if the `System.Collections.Concurrent.Partitioner` can create partitions dynamically as they are requested; `false` if the `System.Collections.Concurrent.Partitioner` can only allocate partitions statically.</returns>
  public bool SupportsDynamicPartitions { get; }

  /// <summary>Creates an object that can partition the underlying collection into a variable number of partitions.</summary>
  /// <exception cref="T:System.NotSupportedException">Dynamic partitioning is not supported by the base class. You must implement it in a derived class.</exception>
  /// <returns>An object that can create partitions over the underlying data source.</returns>
  public IEnumerable<TSource> GetDynamicPartitions();

  /// <summary>Partitions the underlying collection into the given number of partitions.</summary>
  /// <param name="partitionCount">The number of partitions to create.</param>
  /// <returns>A list containing `partitionCount` enumerators.</returns>
  public IList<IEnumerator<TSource>> GetPartitions(int partitionCount);
}
