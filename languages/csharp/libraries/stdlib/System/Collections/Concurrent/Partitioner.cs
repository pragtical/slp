using System.Collections.Concurrent;

/// <summary>Provides common partitioning strategies for arrays, lists, and enumerables.</summary>
public class Partitioner {

  /// <summary>Creates a partitioner that chunks the user-specified range.</summary>
  /// <param name="fromInclusive">The lower, inclusive bound of the range.</param>
  /// <param name="toExclusive">The upper, exclusive bound of the range.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `toExclusive` argument is less than or equal to the `fromInclusive` argument.</exception>
  /// <returns>A partitioner.</returns>
  public static OrderablePartitioner<Tuple<int,int>> Create(int fromInclusive, int toExclusive);

  /// <summary>Creates a partitioner that chunks the user-specified range.</summary>
  /// <param name="fromInclusive">The lower, inclusive bound of the range.</param>
  /// <param name="toExclusive">The upper, exclusive bound of the range.</param>
  /// <param name="rangeSize">The size of each subrange.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `toExclusive` argument is less than or equal to the `fromInclusive` argument. -or- The `rangeSize` argument is less than or equal to 0.</exception>
  /// <returns>A partitioner.</returns>
  public static OrderablePartitioner<Tuple<int,int>> Create(int fromInclusive, int toExclusive, int rangeSize);

  /// <summary>Creates a partitioner that chunks the user-specified range.</summary>
  /// <param name="fromInclusive">The lower, inclusive bound of the range.</param>
  /// <param name="toExclusive">The upper, exclusive bound of the range.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `toExclusive` argument is less than or equal to the `fromInclusive` argument.</exception>
  /// <returns>A partitioner.</returns>
  public static OrderablePartitioner<Tuple<long,long>> Create(long fromInclusive, long toExclusive);

  /// <summary>Creates a partitioner that chunks the user-specified range.</summary>
  /// <param name="fromInclusive">The lower, inclusive bound of the range.</param>
  /// <param name="toExclusive">The upper, exclusive bound of the range.</param>
  /// <param name="rangeSize">The size of each subrange.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `toExclusive` argument is less than or equal to the `fromInclusive` argument. -or- The `rangeSize` argument is less than or equal to 0.</exception>
  /// <returns>A partitioner.</returns>
  public static OrderablePartitioner<Tuple<long,long>> Create(long fromInclusive, long toExclusive, long rangeSize);

  /// <summary>Creates an orderable partitioner from a `System.Collections.Generic.IEnumerable` instance.</summary>
  /// <param name="source">The enumerable to be partitioned.</param>
  /// <returns>An orderable partitioner based on the input array.</returns>
  public static OrderablePartitioner<TSource> Create<TSource>(IEnumerable<TSource> source);

  /// <summary>Creates an orderable partitioner from a `System.Collections.Generic.IEnumerable` instance.</summary>
  /// <param name="source">The enumerable to be partitioned.</param>
  /// <param name="partitionerOptions">Options to control the buffering behavior of the partitioner.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `partitionerOptions` argument specifies an invalid value for `System.Collections.Concurrent.EnumerablePartitionerOptions`.</exception>
  /// <returns>An orderable partitioner based on the input array.</returns>
  public static OrderablePartitioner<TSource> Create<TSource>(IEnumerable<TSource> source, EnumerablePartitionerOptions partitionerOptions);

  /// <summary>Creates an orderable partitioner from an `System.Collections.Generic.IList` instance.</summary>
  /// <param name="list">The list to be partitioned.</param>
  /// <param name="loadBalance">A Boolean value that indicates whether the created partitioner should dynamically load balance between partitions rather than statically partition.</param>
  /// <returns>An orderable partitioner based on the input list.</returns>
  public static OrderablePartitioner<TSource> Create<TSource>(IList<TSource> list, bool loadBalance);

  /// <summary>Creates an orderable partitioner from a `System.Array` instance.</summary>
  /// <param name="array">The array to be partitioned.</param>
  /// <param name="loadBalance">A Boolean value that indicates whether the created partitioner should dynamically load balance between partitions rather than statically partition.</param>
  /// <returns>An orderable partitioner based on the input array.</returns>
  public static OrderablePartitioner<TSource> Create<TSource>(TSource[] array, bool loadBalance);
}
