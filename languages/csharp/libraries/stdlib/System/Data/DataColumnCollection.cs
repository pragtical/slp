using System.Data;

/// <summary>Represents a collection of `System.Data.DataColumn` objects for a `System.Data.DataTable`.</summary>
public class DataColumnCollection : InternalDataCollectionBase {

  /// <summary>Gets the `System.Data.DataColumn` from the collection at the specified index.</summary>
  /// <param name="index">The zero-based index of the column to return.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index value is greater than the number of items in the collection.</exception>
  /// <returns>The `System.Data.DataColumn` at the specified index.</returns>
  public DataColumn Item { get; }

  /// <summary>Gets the `System.Data.DataColumn` from the collection with the specified name.</summary>
  /// <param name="name">The `System.Data.DataColumn.ColumnName` of the column to return.</param>
  /// <returns>The `System.Data.DataColumn` in the collection with the specified `System.Data.DataColumn.ColumnName`; otherwise a null value if the `System.Data.DataColumn` does not exist.</returns>
  public DataColumn Item { get; }

  /// <summary>Occurs when the columns collection changes, either by adding or removing a column.</summary>
  public event CollectionChangeEventHandler CollectionChanged;

  /// <summary>Creates and adds a `System.Data.DataColumn` object to the `System.Data.DataColumnCollection`.</summary>
  /// <returns>The newly created `System.Data.DataColumn`.</returns>
  public DataColumn Add();

  /// <summary>Creates and adds the specified `System.Data.DataColumn` object to the `System.Data.DataColumnCollection`.</summary>
  /// <param name="column">The `System.Data.DataColumn` to add.</param>
  /// <exception cref="T:System.ArgumentNullException">The `column` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The column already belongs to this collection, or to another collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a column with the specified name. (The comparison is not case-sensitive.)</exception>
  /// <exception cref="T:System.Data.InvalidExpressionException">The expression is invalid. See the `System.Data.DataColumn.Expression` property for more information about how to create expressions.</exception>
  public void Add(DataColumn column);

  /// <summary>Creates and adds a `System.Data.DataColumn` object that has the specified name to the `System.Data.DataColumnCollection`.</summary>
  /// <param name="columnName">The name of the column.</param>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a column with the specified name. (The comparison is not case-sensitive.)</exception>
  /// <returns>The newly created `System.Data.DataColumn`.</returns>
  public DataColumn Add(string columnName);

  /// <summary>Creates and adds a `System.Data.DataColumn` object that has the specified name and type to the `System.Data.DataColumnCollection`.</summary>
  /// <param name="columnName">The `System.Data.DataColumn.ColumnName` to use when you create the column.</param>
  /// <param name="type">The `System.Data.DataColumn.DataType` of the new column.</param>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a column with the specified name. (The comparison is not case-sensitive.)</exception>
  /// <exception cref="T:System.Data.InvalidExpressionException">The expression is invalid. See the `System.Data.DataColumn.Expression` property for more information about how to create expressions.</exception>
  /// <returns>The newly created `System.Data.DataColumn`.</returns>
  public DataColumn Add(string columnName, Type type);

  /// <summary>Creates and adds a `System.Data.DataColumn` object that has the specified name, type, and expression to the `System.Data.DataColumnCollection`.</summary>
  /// <param name="columnName">The name to use when you create the column.</param>
  /// <param name="type">The `System.Data.DataColumn.DataType` of the new column.</param>
  /// <param name="expression">The expression to assign to the `System.Data.DataColumn.Expression` property.</param>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a column with the specified name. (The comparison is not case-sensitive.)</exception>
  /// <exception cref="T:System.Data.InvalidExpressionException">The expression is invalid. See the `System.Data.DataColumn.Expression` property for more information about how to create expressions.</exception>
  /// <returns>The newly created `System.Data.DataColumn`.</returns>
  public DataColumn Add(string columnName, Type type, string expression);

  /// <summary>Copies the elements of the specified `System.Data.DataColumn` array to the end of the collection.</summary>
  /// <param name="columns">The array of `System.Data.DataColumn` objects to add to the collection.</param>
  public void AddRange(DataColumn[] columns);

  /// <summary>Checks whether a specific column can be removed from the collection.</summary>
  /// <param name="column">A `System.Data.DataColumn` in the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">The `column` parameter is null.</exception>
  /// <exception cref="T:System.ArgumentException">The column does not belong to this collection. -or- The column is part of a relationship. -or- Another column's expression depends on this column.</exception>
  /// <returns>`true` if the column can be removed. `false` if, - The `column` parameter is `null`. - The column does not belong to this collection. - The column is part of a relationship. - Another column's expression depends on this column.</returns>
  public bool CanRemove(DataColumn column);

  /// <summary>Clears the collection of any columns.</summary>
  public void Clear();

  /// <summary>Checks whether the collection contains a column with the specified name.</summary>
  /// <param name="name">The `System.Data.DataColumn.ColumnName` of the column to look for.</param>
  /// <returns>`true` if a column exists with this name; otherwise, `false`.</returns>
  public bool Contains(string name);

  /// <summary>Copies the entire collection into an existing array, starting at a specified index within the array.</summary>
  /// <param name="array">An array of `System.Data.DataColumn` objects to copy the collection into.</param>
  /// <param name="index">The index to start from.</param>
  public void CopyTo(DataColumn[] array, int index);

  /// <summary>Gets the index of a column specified by name.</summary>
  /// <param name="column">The name of the column to return.</param>
  /// <returns>The index of the column specified by `column` if it is found; otherwise, -1.</returns>
  public int IndexOf(DataColumn column);

  /// <summary>Gets the index of the column with the specific name (the name is not case sensitive).</summary>
  /// <param name="columnName">The name of the column to find.</param>
  /// <returns>The zero-based index of the column with the specified name, or -1 if the column does not exist in the collection.</returns>
  public int IndexOf(string columnName);

  /// <summary>Removes the specified `System.Data.DataColumn` object from the collection.</summary>
  /// <param name="column">The `System.Data.DataColumn` to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The `column` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The column does not belong to this collection. -Or- The column is part of a relationship. -Or- Another column's expression depends on this column.</exception>
  public void Remove(DataColumn column);

  /// <summary>Removes the `System.Data.DataColumn` object that has the specified name from the collection.</summary>
  /// <param name="name">The name of the column to remove.</param>
  /// <exception cref="T:System.ArgumentException">The collection does not have a column with the specified name.</exception>
  public void Remove(string name);

  /// <summary>Removes the column at the specified index from the collection.</summary>
  /// <param name="index">The index of the column to remove.</param>
  /// <exception cref="T:System.ArgumentException">The collection does not have a column at the specified index.</exception>
  public void RemoveAt(int index);
}
