using System.Data.Common;

/// <summary>The base class for a collection of instances of `System.Data.Common.DbBatchCommand`, contained in a `System.Data.Common.DbBatch`.</summary>
public class DbBatchCommandCollection {

  /// <summary>Gets the number of elements contained in the `System.Collections.Generic.ICollection`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
  public int Count { get; }

  /// <summary>Specifies whether the collection is read-only.</summary>
  /// <returns>`true` if the collection is read-only; otherwise `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the `System.Data.Common.DbBatchCommand` at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Data.Common.DbBatchCommand`.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The specified index does not exist.</exception>
  /// <returns>The `System.Data.Common.DbBatchCommand` at the specified index.</returns>
  public DbBatchCommand Item { get; set; }

  /// <summary>Returns the `System.Data.Common.DbBatchCommand` object at the specified index in the collection.</summary>
  /// <returns>The `System.Data.Common.DbBatchCommand` object at the specified index in the collection.</returns>
  public IEnumerator<DbBatchCommand> GetEnumerator();

  /// <summary>Adds the specified `System.Data.Common.DbBatchCommand` object to the `System.Data.Common.DbBatchCommandCollection`.</summary>
  /// <param name="item">The object to add to the `System.Collections.Generic.ICollection`.</param>
  public void Add(DbBatchCommand item);

  /// <summary>Removes all `System.Data.Common.DbBatchCommand` values from the `System.Data.Common.DbBatchCommandCollection`.</summary>
  public void Clear();

  /// <summary>Indicates whether a `System.Data.Common.DbBatchCommand` is contained in the collection.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.ICollection`.</param>
  /// <returns>`true` if the `System.Data.Common.DbBatchCommand` is in the collection; otherwise `false`.</returns>
  public bool Contains(DbBatchCommand item);

  /// <summary>Copies the elements of the `System.Collections.Generic.ICollection` to an `System.Array`, starting at a particular `System.Array` index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.ICollection`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  public void CopyTo(DbBatchCommand[] array, int arrayIndex);

  /// <summary>Removes the specified `System.Data.Common.DbBatchCommand` object from the collection.</summary>
  /// <param name="item">The object to remove from the `System.Collections.Generic.ICollection`.</param>
  /// <returns>`true` if `item` was successfully removed; otherwise, `false`. This method also returns `false` if `item` was not found in the `System.Data.Common.DbBatchCommandCollection`.</returns>
  public bool Remove(DbBatchCommand item);

  /// <summary>Returns the index of the specified `System.Data.Common.DbBatchCommand` object.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.IList`.</param>
  /// <returns>The index of the specified `System.Data.Common.DbBatchCommand` object.</returns>
  public int IndexOf(DbBatchCommand item);

  /// <summary>Inserts the specified index of the `System.Data.Common.DbBatchCommand` object with the specified name into the collection at the specified index.</summary>
  /// <param name="index">The index at which to insert the `System.Data.Common.DbBatchCommand` object.</param>
  /// <param name="item">The object to insert into the `System.Collections.Generic.IList`.</param>
  public void Insert(int index, DbBatchCommand item);

  /// <summary>Removes the `System.Data.Common.DbBatchCommand` object at the specified from the collection.</summary>
  /// <param name="index">The index where the `System.Data.Common.DbBatchCommand` object is located.</param>
  public void RemoveAt(int index);
}
