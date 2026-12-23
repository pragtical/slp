using System.Data.Common;

/// <summary>Contains a collection of `System.Data.Common.DataColumnMapping` objects.</summary>
public class DataColumnMappingCollection : MarshalByRefObject {

  /// <summary>Gets the number of `System.Data.Common.DataColumnMapping` objects in the collection.</summary>
  /// <returns>The number of items in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the `System.Data.Common.DataColumnMapping` object at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Data.Common.DataColumnMapping` object to find.</param>
  /// <returns>The `System.Data.Common.DataColumnMapping` object at the specified index.</returns>
  public DataColumnMapping Item { get; set; }

  /// <summary>Gets or sets the `System.Data.Common.DataColumnMapping` object with the specified source column name.</summary>
  /// <param name="sourceColumn">The case-sensitive name of the source column.</param>
  /// <returns>The `System.Data.Common.DataColumnMapping` object with the specified source column name.</returns>
  public DataColumnMapping Item { get; set; }

  /// <summary>Creates an empty `System.Data.Common.DataColumnMappingCollection`.</summary>
  public DataColumnMappingCollection();

  /// <summary>Adds a `System.Data.Common.DataColumnMapping` object to the collection.</summary>
  /// <param name="value">A `DataColumnMapping` object to add to the collection.</param>
  /// <exception cref="T:System.InvalidCastException">The object passed in was not a `System.Data.Common.DataColumnMapping` object.</exception>
  /// <returns>The index of the `DataColumnMapping` object that was added to the collection.</returns>
  public int Add(object value);

  /// <summary>Adds a `System.Data.Common.DataColumnMapping` object to the collection when given a source column name and a `System.Data.DataSet` column name.</summary>
  /// <param name="sourceColumn">The case-sensitive name of the source column to map to.</param>
  /// <param name="dataSetColumn">The name, which is not case-sensitive, of the `System.Data.DataSet` column to map to.</param>
  /// <returns>The `DataColumnMapping` object that was added to the collection.</returns>
  public DataColumnMapping Add(string sourceColumn, string dataSetColumn);

  /// <summary>Copies the elements of the specified `System.Array` to the end of the collection.</summary>
  /// <param name="values">The `System.Array` to add to the collection.</param>
  public void AddRange(Array values);

  /// <summary>Copies the elements of the specified `System.Data.Common.DataColumnMapping` array to the end of the collection.</summary>
  /// <param name="values">The array of `System.Data.Common.DataColumnMapping` objects to add to the collection.</param>
  public void AddRange(DataColumnMapping[] values);

  /// <summary>Removes all `System.Data.Common.DataColumnMapping` objects from the collection.</summary>
  public void Clear();

  /// <summary>Gets a value indicating whether a `System.Data.Common.DataColumnMapping` object with the given `System.Object` exists in the collection.</summary>
  /// <param name="value">An `System.Object` that is the `System.Data.Common.DataColumnMapping`.</param>
  /// <exception cref="T:System.InvalidCastException">The object passed in was not a `System.Data.Common.DataColumnMapping` object.</exception>
  /// <returns>`true` if the collection contains the specified `System.Data.Common.DataColumnMapping` object; otherwise, `false`.</returns>
  public bool Contains(object value);

  /// <summary>Gets a value indicating whether a `System.Data.Common.DataColumnMapping` object with the given source column name exists in the collection.</summary>
  /// <param name="value">The case-sensitive source column name of the `System.Data.Common.DataColumnMapping` object.</param>
  /// <returns>`true` if collection contains a `System.Data.Common.DataColumnMapping` object with the specified source column name; otherwise, `false`.</returns>
  public bool Contains(string value);

  /// <summary>Copies the elements of the `System.Data.Common.DataColumnMappingCollection` to the specified array.</summary>
  /// <param name="array">An `System.Array` to which to copy `System.Data.Common.DataColumnMappingCollection` elements.</param>
  /// <param name="index">The starting index of the array.</param>
  public void CopyTo(Array array, int index);

  /// <summary>Copies the elements of the `System.Data.Common.DataColumnMappingCollection` to the specified `System.Data.Common.DataColumnMapping` array.</summary>
  /// <param name="array">A `System.Data.Common.DataColumnMapping` array to which to copy the `System.Data.Common.DataColumnMappingCollection` elements.</param>
  /// <param name="index">The zero-based index in the `array` at which copying begins.</param>
  public void CopyTo(DataColumnMapping[] array, int index);

  /// <summary>Gets the `System.Data.Common.DataColumnMapping` object with the specified `System.Data.DataSet` column name.</summary>
  /// <param name="value">The name, which is not case-sensitive, of the `System.Data.DataSet` column to find.</param>
  /// <returns>The `System.Data.Common.DataColumnMapping` object with the specified `System.Data.DataSet` column name.</returns>
  public DataColumnMapping GetByDataSetColumn(string value);

  /// <summary>Gets a `System.Data.Common.DataColumnMapping` for the specified `System.Data.Common.DataColumnMappingCollection`, source column name, and `System.Data.MissingMappingAction`.</summary>
  /// <param name="columnMappings">The `System.Data.Common.DataColumnMappingCollection`.</param>
  /// <param name="sourceColumn">The case-sensitive source column name to find.</param>
  /// <param name="mappingAction">One of the `System.Data.MissingMappingAction` values.</param>
  /// <exception cref="T:System.InvalidOperationException">The `mappingAction` parameter was set to `Error`, and no mapping was specified.</exception>
  /// <returns>A `System.Data.Common.DataColumnMapping` object.</returns>
  public static DataColumnMapping GetColumnMappingBySchemaAction(DataColumnMappingCollection columnMappings, string sourceColumn, MissingMappingAction mappingAction);

  /// <summary>A static method that returns a `System.Data.DataColumn` object without instantiating a `System.Data.Common.DataColumnMappingCollection` object.</summary>
  /// <param name="columnMappings">The `System.Data.Common.DataColumnMappingCollection`.</param>
  /// <param name="sourceColumn">The case-sensitive column name from a data source.</param>
  /// <param name="dataType">The data type for the column being mapped.</param>
  /// <param name="dataTable">An instance of `System.Data.DataTable`.</param>
  /// <param name="mappingAction">One of the `System.Data.MissingMappingAction` values.</param>
  /// <param name="schemaAction">Determines the action to take when the existing `System.Data.DataSet` schema does not match incoming data.</param>
  /// <returns>A `System.Data.DataColumn` object.</returns>
  public static DataColumn GetDataColumn(DataColumnMappingCollection columnMappings, string sourceColumn, Type dataType, DataTable dataTable, MissingMappingAction mappingAction, MissingSchemaAction schemaAction);

  /// <summary>Gets an enumerator that can iterate through the collection.</summary>
  /// <returns>An `System.Collections.IEnumerator` that can be used to iterate through the collection.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Gets the location of the specified `System.Object` that is a `System.Data.Common.DataColumnMapping` within the collection.</summary>
  /// <param name="value">An `System.Object` that is the `System.Data.Common.DataColumnMapping` to find.</param>
  /// <returns>The zero-based location of the specified `System.Object` that is a `System.Data.Common.DataColumnMapping` within the collection.</returns>
  public int IndexOf(object value);

  /// <summary>Gets the location of the `System.Data.Common.DataColumnMapping` with the specified source column name.</summary>
  /// <param name="sourceColumn">The case-sensitive name of the source column.</param>
  /// <returns>The zero-based location of the `System.Data.Common.DataColumnMapping` with the specified case-sensitive source column name.</returns>
  public int IndexOf(string sourceColumn);

  /// <summary>Gets the location of the specified `System.Data.Common.DataColumnMapping` with the given `System.Data.DataSet` column name.</summary>
  /// <param name="dataSetColumn">The name, which is not case-sensitive, of the data set column to find.</param>
  /// <returns>The zero-based location of the specified `System.Data.Common.DataColumnMapping` with the given `DataSet` column name, or -1 if the `DataColumnMapping` object does not exist in the collection.</returns>
  public int IndexOfDataSetColumn(string dataSetColumn);

  /// <summary>Inserts a `System.Data.Common.DataColumnMapping` object into the `System.Data.Common.DataColumnMappingCollection` at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Data.Common.DataColumnMapping` object to insert.</param>
  /// <param name="value">The `System.Data.Common.DataColumnMapping` object.</param>
  public void Insert(int index, DataColumnMapping value);

  /// <summary>Inserts a `System.Data.Common.DataColumnMapping` object into the `System.Data.Common.DataColumnMappingCollection` at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Data.Common.DataColumnMapping` object to insert.</param>
  /// <param name="value">The `System.Data.Common.DataColumnMapping` object.</param>
  public void Insert(int index, object value);

  /// <summary>Removes the specified `System.Data.Common.DataColumnMapping` from the collection.</summary>
  /// <param name="value">The `System.Data.Common.DataColumnMapping` to remove.</param>
  public void Remove(DataColumnMapping value);

  /// <summary>Removes the `System.Object` that is a `System.Data.Common.DataColumnMapping` from the collection.</summary>
  /// <param name="value">The `System.Object` that is the `System.Data.Common.DataColumnMapping` to remove.</param>
  /// <exception cref="T:System.InvalidCastException">The object specified was not a `System.Data.Common.DataColumnMapping` object.</exception>
  /// <exception cref="T:System.ArgumentException">The object specified is not in the collection.</exception>
  public void Remove(object value);

  /// <summary>Removes the `System.Data.Common.DataColumnMapping` object with the specified index from the collection.</summary>
  /// <param name="index">The zero-based index of the `System.Data.Common.DataColumnMapping` object to remove.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">There is no `System.Data.Common.DataColumnMapping` object with the specified index.</exception>
  public void RemoveAt(int index);

  /// <summary>Removes the `System.Data.Common.DataColumnMapping` object with the specified source column name from the collection.</summary>
  /// <param name="sourceColumn">The case-sensitive source column name.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">There is no `System.Data.Common.DataColumnMapping` object with the specified source column name.</exception>
  public void RemoveAt(string sourceColumn);
}
