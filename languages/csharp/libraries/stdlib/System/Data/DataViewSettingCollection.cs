using System.Data;

/// <summary>Contains a read-only collection of `System.Data.DataViewSetting` objects for each `System.Data.DataTable` in a `System.Data.DataSet`.</summary>
public class DataViewSettingCollection {

  /// <summary>Gets the number of `System.Data.DataViewSetting` objects in the `System.Data.DataViewSettingCollection`.</summary>
  /// <returns>The number of `System.Data.DataViewSetting` objects in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the `System.Data.DataViewSettingCollection` is read-only.</summary>
  /// <returns>Always returns `true` to indicate the collection is read-only.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value that indicates whether access to the `System.Data.DataViewSettingCollection` is synchronized (thread-safe).</summary>
  /// <returns>This property is always `false`, unless overridden by a derived class.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets the `System.Data.DataViewSetting` objects of the specified `System.Data.DataTable` from the collection.</summary>
  /// <param name="table">The `System.Data.DataTable` to find.</param>
  /// <returns>A collection of `System.Data.DataViewSetting` objects.</returns>
  public DataViewSetting Item { get; set; }

  /// <summary>Gets the `System.Data.DataViewSetting` objects of the `System.Data.DataTable` specified by its index.</summary>
  /// <param name="index">The zero-based index of the `System.Data.DataTable` to find.</param>
  /// <returns>A collection of `System.Data.DataViewSetting` objects.</returns>
  public DataViewSetting Item { get; set; }

  /// <summary>Gets the `System.Data.DataViewSetting` of the `System.Data.DataTable` specified by its name.</summary>
  /// <param name="tableName">The name of the `System.Data.DataTable` to find.</param>
  /// <returns>A collection of `System.Data.DataViewSetting` objects.</returns>
  public DataViewSetting Item { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Data.DataViewSettingCollection`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Data.DataViewSettingCollection`.</returns>
  public object SyncRoot { get; }

  /// <summary>Copies the collection objects to a one-dimensional `System.Array` instance starting at the specified index.</summary>
  /// <param name="ar">The one-dimensional `System.Array` that is the destination of the values copied from the collection.</param>
  /// <param name="index">The index of the array at which to start inserting.</param>
  public void CopyTo(Array ar, int index);

  /// <summary>Copies the collection objects to a one-dimensional `System.Array` instance starting at the specified index.</summary>
  /// <param name="ar">The one-dimensional `System.Array` that is the destination of the values copied from the collection.</param>
  /// <param name="index">The index of the array at which to start inserting.</param>
  public void CopyTo(DataViewSetting[] ar, int index);

  /// <summary>Gets an `System.Collections.IEnumerator` for the collection.</summary>
  /// <returns>An `System.Collections.IEnumerator` object.</returns>
  public IEnumerator GetEnumerator();
}
