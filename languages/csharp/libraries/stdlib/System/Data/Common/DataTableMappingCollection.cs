using System.Data.Common;

/// <summary>A collection of `System.Data.Common.DataTableMapping` objects. This class cannot be inherited.</summary>
public class DataTableMappingCollection : MarshalByRefObject {

  /// <summary>Gets the number of `System.Data.Common.DataTableMapping` objects in the collection.</summary>
  /// <returns>The number of `DataTableMapping` objects in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the `System.Data.Common.DataTableMapping` object at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Data.Common.DataTableMapping` object to return.</param>
  /// <returns>The `System.Data.Common.DataTableMapping` object at the specified index.</returns>
  public DataTableMapping Item { get; set; }

  /// <summary>Gets or sets the `System.Data.Common.DataTableMapping` object with the specified source table name.</summary>
  /// <param name="sourceTable">The case-sensitive name of the source table.</param>
  /// <returns>The `System.Data.Common.DataTableMapping` object with the specified source table name.</returns>
  public DataTableMapping Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Data.Common.DataTableMappingCollection` class. This new instance is empty, that is, it does not yet contain any `System.Data.Common.DataTableMapping` objects.</summary>
  public DataTableMappingCollection();

  /// <summary>Adds an `System.Object` that is a table mapping to the collection.</summary>
  /// <param name="value">A `DataTableMapping` object to add to the collection.</param>
  /// <exception cref="T:System.InvalidCastException">The object passed in was not a `System.Data.Common.DataTableMapping` object.</exception>
  /// <returns>The index of the `DataTableMapping` object added to the collection.</returns>
  public int Add(object value);

  /// <summary>Adds a `System.Data.Common.DataTableMapping` object to the collection when given a source table name and a `System.Data.DataSet` table name.</summary>
  /// <param name="sourceTable">The case-sensitive name of the source table to map from.</param>
  /// <param name="dataSetTable">The name, which is not case-sensitive, of the `System.Data.DataSet` table to map to.</param>
  /// <returns>The `System.Data.Common.DataTableMapping` object that was added to the collection.</returns>
  public DataTableMapping Add(string sourceTable, string dataSetTable);

  /// <summary>Copies the elements of the specified `System.Array` to the end of the collection.</summary>
  /// <param name="values">An `System.Array` of values to add to the collection.</param>
  public void AddRange(Array values);

  /// <summary>Copies the elements of the specified `System.Data.Common.DataTableMapping` array to the end of the collection.</summary>
  /// <param name="values">The array of `System.Data.Common.DataTableMapping` objects to add to the collection.</param>
  public void AddRange(DataTableMapping[] values);

  /// <summary>Removes all `System.Data.Common.DataTableMapping` objects from the collection.</summary>
  public void Clear();

  /// <summary>Gets a value indicating whether the given `System.Data.Common.DataTableMapping` object exists in the collection.</summary>
  /// <param name="value">An `System.Object` that is the `System.Data.Common.DataTableMapping`.</param>
  /// <returns>`true` if this collection contains the specified `System.Data.Common.DataTableMapping`; otherwise `false`.</returns>
  public bool Contains(object value);

  /// <summary>Gets a value indicating whether a `System.Data.Common.DataTableMapping` object with the specified source table name exists in the collection.</summary>
  /// <param name="value">The case-sensitive source table name containing the `System.Data.Common.DataTableMapping` object.</param>
  /// <returns>`true` if the collection contains a `System.Data.Common.DataTableMapping` object with this source table name; otherwise `false`.</returns>
  public bool Contains(string value);

  /// <summary>Copies the elements of the `System.Data.Common.DataTableMappingCollection` to the specified array.</summary>
  /// <param name="array">An `System.Array` to which to copy the `System.Data.Common.DataTableMappingCollection` elements.</param>
  /// <param name="index">The starting index of the array.</param>
  public void CopyTo(Array array, int index);

  /// <summary>Copies the elements of the `System.Data.Common.DataTableMapping` to the specified array.</summary>
  /// <param name="array">A `System.Data.Common.DataTableMapping` to which to copy the `System.Data.Common.DataTableMappingCollection` elements.</param>
  /// <param name="index">The starting index of the array.</param>
  public void CopyTo(DataTableMapping[] array, int index);

  /// <summary>Gets the `System.Data.Common.DataTableMapping` object with the specified `System.Data.DataSet` table name.</summary>
  /// <param name="dataSetTable">The name, which is not case-sensitive, of the `System.Data.DataSet` table to find.</param>
  /// <returns>The `System.Data.Common.DataTableMapping` object with the specified `System.Data.DataSet` table name.</returns>
  public DataTableMapping GetByDataSetTable(string dataSetTable);

  /// <summary>Gets an enumerator that can iterate through the collection.</summary>
  /// <returns>An `System.Collections.IEnumerator` that can be used to iterate through the collection.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Gets a `System.Data.Common.DataColumnMapping` object with the specified source table name and `System.Data.DataSet` table name, using the given `System.Data.MissingMappingAction`.</summary>
  /// <param name="tableMappings">The `System.Data.Common.DataTableMappingCollection` collection to search.</param>
  /// <param name="sourceTable">The case-sensitive name of the mapped source table.</param>
  /// <param name="dataSetTable">The name, which is not case-sensitive, of the mapped `System.Data.DataSet` table.</param>
  /// <param name="mappingAction">One of the `System.Data.MissingMappingAction` values.</param>
  /// <exception cref="T:System.InvalidOperationException">The `mappingAction` parameter was set to `Error`, and no mapping was specified.</exception>
  /// <returns>A `System.Data.Common.DataTableMapping` object.</returns>
  public static DataTableMapping GetTableMappingBySchemaAction(DataTableMappingCollection tableMappings, string sourceTable, string dataSetTable, MissingMappingAction mappingAction);

  /// <summary>Gets the location of the specified `System.Data.Common.DataTableMapping` object within the collection.</summary>
  /// <param name="value">An `System.Object` that is the `System.Data.Common.DataTableMapping` object to find.</param>
  /// <returns>The zero-based location of the specified `System.Data.Common.DataTableMapping` object within the collection.</returns>
  public int IndexOf(object value);

  /// <summary>Gets the location of the `System.Data.Common.DataTableMapping` object with the specified source table name.</summary>
  /// <param name="sourceTable">The case-sensitive name of the source table.</param>
  /// <returns>The zero-based location of the `System.Data.Common.DataTableMapping` object with the specified source table name.</returns>
  public int IndexOf(string sourceTable);

  /// <summary>Gets the location of the `System.Data.Common.DataTableMapping` object with the specified `System.Data.DataSet` table name.</summary>
  /// <param name="dataSetTable">The name, which is not case-sensitive, of the `DataSet` table to find.</param>
  /// <returns>The zero-based location of the `System.Data.Common.DataTableMapping` object with the given `System.Data.DataSet` table name, or -1 if the `System.Data.Common.DataTableMapping` object does not exist in the collection.</returns>
  public int IndexOfDataSetTable(string dataSetTable);

  /// <summary>Inserts a `System.Data.Common.DataTableMapping` object into the `System.Data.Common.DataTableMappingCollection` at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Data.Common.DataTableMapping` object to insert.</param>
  /// <param name="value">The `System.Data.Common.DataTableMapping` object to insert.</param>
  public void Insert(int index, DataTableMapping value);

  /// <summary>Inserts a `System.Data.Common.DataTableMapping` object into the `System.Data.Common.DataTableMappingCollection` at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Data.Common.DataTableMapping` object to insert.</param>
  /// <param name="value">The `System.Data.Common.DataTableMapping` object to insert.</param>
  public void Insert(int index, object value);

  /// <summary>Removes the specified `System.Data.Common.DataTableMapping` object from the collection.</summary>
  /// <param name="value">The `System.Data.Common.DataTableMapping` object to remove.</param>
  public void Remove(DataTableMapping value);

  /// <summary>Removes the specified `System.Data.Common.DataTableMapping` object from the collection.</summary>
  /// <param name="value">The `System.Data.Common.DataTableMapping` object to remove.</param>
  /// <exception cref="T:System.InvalidCastException">The object specified was not a `System.Data.Common.DataTableMapping` object.</exception>
  /// <exception cref="T:System.ArgumentException">The object specified is not in the collection.</exception>
  public void Remove(object value);

  /// <summary>Removes the `System.Data.Common.DataTableMapping` object located at the specified index from the collection.</summary>
  /// <param name="index">The zero-based index of the `System.Data.Common.DataTableMapping` object to remove.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">A `System.Data.Common.DataTableMapping` object does not exist with the specified index.</exception>
  public void RemoveAt(int index);

  /// <summary>Removes the `System.Data.Common.DataTableMapping` object with the specified source table name from the collection.</summary>
  /// <param name="sourceTable">The case-sensitive source table name to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">A `System.Data.Common.DataTableMapping` object does not exist with the specified source table name.</exception>
  public void RemoveAt(string sourceTable);
}
