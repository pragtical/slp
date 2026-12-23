using System.Data;

/// <summary>Represents a collection of rows for a `System.Data.DataTable`.</summary>
public class DataRowCollection : InternalDataCollectionBase {

  /// <summary>Gets the total number of `System.Data.DataRow` objects in this collection.</summary>
  /// <returns>The total number of `System.Data.DataRow` objects in this collection.</returns>
  public int Count { get; }

  /// <summary>Gets the row at the specified index.</summary>
  /// <param name="index">The zero-based index of the row to return.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index value is greater than the number of items in the collection.</exception>
  /// <returns>The specified `System.Data.DataRow`.</returns>
  public DataRow Item { get; }

  /// <summary>Adds the specified `System.Data.DataRow` to the `System.Data.DataRowCollection` object.</summary>
  /// <param name="row">The `System.Data.DataRow` to add.</param>
  /// <exception cref="T:System.ArgumentNullException">The row is null.</exception>
  /// <exception cref="T:System.ArgumentException">The row either belongs to another table or already belongs to this table.</exception>
  /// <exception cref="T:System.Data.ConstraintException">The addition invalidates a constraint.</exception>
  /// <exception cref="T:System.Data.NoNullAllowedException">The addition tries to put a null in a `System.Data.DataColumn` where `System.Data.DataColumn.AllowDBNull` is false.</exception>
  public void Add(DataRow row);

  /// <summary>Creates a row using specified values and adds it to the `System.Data.DataRowCollection`.</summary>
  /// <param name="values">The array of values that are used to create the new row.</param>
  /// <exception cref="T:System.ArgumentException">The array is larger than the number of columns in the table.</exception>
  /// <exception cref="T:System.InvalidCastException">A value does not match its respective column type.</exception>
  /// <exception cref="T:System.Data.ConstraintException">Adding the row invalidates a constraint.</exception>
  /// <exception cref="T:System.Data.NoNullAllowedException">Trying to put a null in a column where `System.Data.DataColumn.AllowDBNull` is false.</exception>
  /// <returns>The new row.</returns>
  public DataRow Add(params object[] values);

  /// <summary>Clears the collection of all rows.</summary>
  /// <exception cref="T:System.Data.InvalidConstraintException">A `System.Data.ForeignKeyConstraint` is enforced on the `System.Data.DataRowCollection`.</exception>
  public void Clear();

  /// <summary>Gets a value that indicates whether the primary key of any row in the collection contains the specified value.</summary>
  /// <param name="key">The value of the primary key to test for.</param>
  /// <exception cref="T:System.Data.MissingPrimaryKeyException">The table does not have a primary key.</exception>
  /// <returns>`true` if the collection contains a `System.Data.DataRow` with the specified primary key value; otherwise, `false`.</returns>
  public bool Contains(object key);

  /// <summary>Gets a value that indicates whether the primary key columns of any row in the collection contain the values specified in the object array.</summary>
  /// <param name="keys">An array of primary key values to test for.</param>
  /// <exception cref="T:System.Data.MissingPrimaryKeyException">The table does not have a primary key.</exception>
  /// <returns>`true` if the `System.Data.DataRowCollection` contains a `System.Data.DataRow` with the specified key values; otherwise, `false`.</returns>
  public bool Contains(object[] keys);

  /// <summary>Copies all the `System.Data.DataRow` objects from the collection into the given array, starting at the given destination array index.</summary>
  /// <param name="ar">The one-dimensional array that is the destination of the elements copied from the `DataRowCollection`. The array must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in the array at which copying begins.</param>
  public void CopyTo(Array ar, int index);

  /// <summary>Copies all the `System.Data.DataRow` objects from the collection into the given array, starting at the given destination array index.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the `DataRowCollection`. The array must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in the array at which copying begins.</param>
  public void CopyTo(DataRow[] array, int index);

  /// <summary>Gets the row specified by the primary key value.</summary>
  /// <param name="key">The primary key value of the `System.Data.DataRow` to find.</param>
  /// <exception cref="T:System.Data.MissingPrimaryKeyException">The table does not have a primary key.</exception>
  /// <returns>A `System.Data.DataRow` that contains the primary key value specified; otherwise a null value if the primary key value does not exist in the `System.Data.DataRowCollection`.</returns>
  public DataRow Find(object key);

  /// <summary>Gets the row that contains the specified primary key values.</summary>
  /// <param name="keys">An array of primary key values to find. The type of the array is `Object`.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">No row corresponds to that index value.</exception>
  /// <exception cref="T:System.Data.MissingPrimaryKeyException">The table does not have a primary key.</exception>
  /// <returns>A `System.Data.DataRow` object that contains the primary key values specified; otherwise a null value if the primary key value does not exist in the `System.Data.DataRowCollection`.</returns>
  public DataRow Find(object[] keys);

  /// <summary>Gets an `System.Collections.IEnumerator` for this collection.</summary>
  /// <returns>An `System.Collections.IEnumerator` for this collection.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Gets the index of the specified `System.Data.DataRow` object.</summary>
  /// <param name="row">The `DataRow` to search for.</param>
  /// <returns>The zero-based index of the row, or -1 if the row is not found in the collection.</returns>
  public int IndexOf(DataRow row);

  /// <summary>Inserts a new row into the collection at the specified location.</summary>
  /// <param name="row">The `System.Data.DataRow` to add.</param>
  /// <param name="pos">The (zero-based) location in the collection where you want to add the `DataRow`.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The `pos` is less than 0.</exception>
  public void InsertAt(DataRow row, int pos);

  /// <summary>Removes the specified `System.Data.DataRow` from the collection.</summary>
  /// <param name="row">The `System.Data.DataRow` to remove.</param>
  public void Remove(DataRow row);

  /// <summary>Removes the row at the specified index from the collection.</summary>
  /// <param name="index">The index of the row to remove.</param>
  public void RemoveAt(int index);
}
