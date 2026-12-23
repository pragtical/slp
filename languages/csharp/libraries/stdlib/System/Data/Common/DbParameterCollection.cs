using System.Data.Common;

/// <summary>The base class for a collection of parameters relevant to a `System.Data.Common.DbCommand`.</summary>
public class DbParameterCollection : MarshalByRefObject {

  /// <summary>Specifies the number of items in the collection.</summary>
  /// <returns>The number of items in the collection.</returns>
  public int Count { get; }

  /// <summary>Specifies whether the collection is a fixed size.</summary>
  /// <returns>`true` if the collection is a fixed size; otherwise `false`.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Specifies whether the collection is read-only.</summary>
  /// <returns>`true` if the collection is read-only; otherwise `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Specifies whether the collection is synchronized.</summary>
  /// <returns>`true` if the collection is synchronized; otherwise `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the `System.Data.Common.DbParameter` at the specified index.</summary>
  /// <param name="index">The zero-based index of the parameter.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The specified index does not exist.</exception>
  /// <returns>The `System.Data.Common.DbParameter` at the specified index.</returns>
  public DbParameter Item { get; set; }

  /// <summary>Gets or sets the `System.Data.Common.DbParameter` with the specified name.</summary>
  /// <param name="parameterName">The name of the `System.Data.Common.DbParameter`.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The specified index does not exist.</exception>
  /// <returns>The `System.Data.Common.DbParameter` with the specified name.</returns>
  public DbParameter Item { get; set; }

  /// <summary>Specifies the `System.Object` to be used to synchronize access to the collection.</summary>
  /// <returns>A `System.Object` to be used to synchronize access to the `System.Data.Common.DbParameterCollection`.</returns>
  public object SyncRoot { get; }

  /// <summary>Adds the specified `System.Data.Common.DbParameter` object to the `System.Data.Common.DbParameterCollection`.</summary>
  /// <param name="value">The `System.Data.Common.DbParameter.Value` of the `System.Data.Common.DbParameter` to add to the collection.</param>
  /// <returns>The index of the `System.Data.Common.DbParameter` object in the collection.</returns>
  public int Add(object value);

  /// <summary>Adds an array of items with the specified values to the `System.Data.Common.DbParameterCollection`.</summary>
  /// <param name="values">An array of values of type `System.Data.Common.DbParameter` to add to the collection.</param>
  public void AddRange(Array values);

  /// <summary>Removes all `System.Data.Common.DbParameter` values from the `System.Data.Common.DbParameterCollection`.</summary>
  public void Clear();

  /// <summary>Indicates whether a `System.Data.Common.DbParameter` with the specified `System.Data.Common.DbParameter.Value` is contained in the collection.</summary>
  /// <param name="value">The `System.Data.Common.DbParameter.Value` of the `System.Data.Common.DbParameter` to look for in the collection.</param>
  /// <returns>`true` if the `System.Data.Common.DbParameter` is in the collection; otherwise `false`.</returns>
  public bool Contains(object value);

  /// <summary>Indicates whether a `System.Data.Common.DbParameter` with the specified name exists in the collection.</summary>
  /// <param name="value">The name of the `System.Data.Common.DbParameter` to look for in the collection.</param>
  /// <returns>`true` if the `System.Data.Common.DbParameter` is in the collection; otherwise `false`.</returns>
  public bool Contains(string value);

  /// <summary>Copies an array of items to the collection starting at the specified index.</summary>
  /// <param name="array">The array of items to copy to the collection.</param>
  /// <param name="index">The index in the collection to copy the items.</param>
  public void CopyTo(Array array, int index);

  /// <summary>Exposes the `System.Collections.IEnumerable.GetEnumerator` method, which supports a simple iteration over a collection by a .NET data provider.</summary>
  /// <returns>An `System.Collections.IEnumerator` that can be used to iterate through the collection.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Returns the index of the specified `System.Data.Common.DbParameter` object.</summary>
  /// <param name="value">The `System.Data.Common.DbParameter` object in the collection.</param>
  /// <returns>The index of the specified `System.Data.Common.DbParameter` object.</returns>
  public int IndexOf(object value);

  /// <summary>Returns the index of the `System.Data.Common.DbParameter` object with the specified name.</summary>
  /// <param name="parameterName">The name of the `System.Data.Common.DbParameter` object in the collection.</param>
  /// <returns>The index of the `System.Data.Common.DbParameter` object with the specified name.</returns>
  public int IndexOf(string parameterName);

  /// <summary>Inserts the specified index of the `System.Data.Common.DbParameter` object with the specified name into the collection at the specified index.</summary>
  /// <param name="index">The index at which to insert the `System.Data.Common.DbParameter` object.</param>
  /// <param name="value">The `System.Data.Common.DbParameter` object to insert into the collection.</param>
  public void Insert(int index, object value);

  /// <summary>Removes the specified `System.Data.Common.DbParameter` object from the collection.</summary>
  /// <param name="value">The `System.Data.Common.DbParameter` object to remove.</param>
  public void Remove(object value);

  /// <summary>Removes the `System.Data.Common.DbParameter` object at the specified from the collection.</summary>
  /// <param name="index">The index where the `System.Data.Common.DbParameter` object is located.</param>
  public void RemoveAt(int index);

  /// <summary>Removes the `System.Data.Common.DbParameter` object with the specified name from the collection.</summary>
  /// <param name="parameterName">The name of the `System.Data.Common.DbParameter` object to remove.</param>
  public void RemoveAt(string parameterName);
}
