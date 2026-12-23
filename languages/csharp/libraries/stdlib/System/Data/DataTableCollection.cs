using System.Data;

/// <summary>Represents the collection of tables for the `System.Data.DataSet`.</summary>
public class DataTableCollection : InternalDataCollectionBase {

  /// <summary>Gets the `System.Data.DataTable` object at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Data.DataTable` to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index value is greater than the number of items in the collection.</exception>
  /// <returns>A `System.Data.DataTable` with the specified index; otherwise `null` if the `System.Data.DataTable` does not exist.</returns>
  public DataTable Item { get; }

  /// <summary>Gets the `System.Data.DataTable` object with the specified name.</summary>
  /// <param name="name">The name of the `DataTable` to find.</param>
  /// <returns>A `System.Data.DataTable` with the specified name; otherwise `null` if the `System.Data.DataTable` does not exist.</returns>
  public DataTable Item { get; }

  /// <summary>Gets the `System.Data.DataTable` object with the specified name in the specified namespace.</summary>
  /// <param name="name">The name of the `DataTable` to find.</param>
  /// <param name="tableNamespace">The name of the `System.Data.DataTable` namespace to look in.</param>
  /// <returns>A `System.Data.DataTable` with the specified name; otherwise `null` if the `System.Data.DataTable` does not exist.</returns>
  public DataTable Item { get; }

  /// <summary>Occurs after the `System.Data.DataTableCollection` is changed because of `System.Data.DataTable` objects being added or removed.</summary>
  public event CollectionChangeEventHandler CollectionChanged;

  /// <summary>Occurs while the `System.Data.DataTableCollection` is changing because of `System.Data.DataTable` objects being added or removed.</summary>
  public event CollectionChangeEventHandler CollectionChanging;

  /// <summary>Creates a new `System.Data.DataTable` object by using a default name and adds it to the collection.</summary>
  /// <returns>The newly created `System.Data.DataTable`.</returns>
  public DataTable Add();

  /// <summary>Adds the specified `DataTable` to the collection.</summary>
  /// <param name="table">The `DataTable` object to add.</param>
  /// <exception cref="T:System.ArgumentNullException">The value specified for the table is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The table already belongs to this collection, or belongs to another collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">A table in the collection has the same name. The comparison is not case sensitive.</exception>
  public void Add(DataTable table);

  /// <summary>Creates a `System.Data.DataTable` object by using the specified name and adds it to the collection.</summary>
  /// <param name="name">The name to give the created `System.Data.DataTable`.</param>
  /// <exception cref="T:System.Data.DuplicateNameException">A table in the collection has the same name. (The comparison is not case sensitive.)</exception>
  /// <returns>The newly created `System.Data.DataTable`.</returns>
  public DataTable Add(string name);

  /// <summary>Creates a `System.Data.DataTable` object by using the specified name and adds it to the collection.</summary>
  /// <param name="name">The name to give the created `System.Data.DataTable`.</param>
  /// <param name="tableNamespace">The namespace to give the created `System.Data.DataTable`.</param>
  /// <exception cref="T:System.Data.DuplicateNameException">A table in the collection has the same name. (The comparison is not case sensitive.)</exception>
  /// <returns>The newly created `System.Data.DataTable`.</returns>
  public DataTable Add(string name, string tableNamespace);

  /// <summary>Copies the elements of the specified `System.Data.DataTable` array to the end of the collection.</summary>
  /// <param name="tables">The array of `System.Data.DataTable` objects to add to the collection.</param>
  public void AddRange(DataTable[] tables);

  /// <summary>Verifies whether the specified `System.Data.DataTable` object can be removed from the collection.</summary>
  /// <param name="table">The `DataTable` in the collection to perform the check against.</param>
  /// <returns>`true` if the table can be removed; otherwise `false`.</returns>
  public bool CanRemove(DataTable table);

  /// <summary>Clears the collection of all `System.Data.DataTable` objects.</summary>
  public void Clear();

  /// <summary>Gets a value that indicates whether a `System.Data.DataTable` object with the specified name exists in the collection.</summary>
  /// <param name="name">The name of the `System.Data.DataTable` to find.</param>
  /// <returns>`true` if the specified table exists; otherwise `false`.</returns>
  public bool Contains(string name);

  /// <summary>Gets a value that indicates whether a `System.Data.DataTable` object with the specified name and table namespace exists in the collection.</summary>
  /// <param name="name">The name of the `System.Data.DataTable` to find.</param>
  /// <param name="tableNamespace">The name of the `System.Data.DataTable` namespace to look in.</param>
  /// <returns>`true` if the specified table exists; otherwise `false`.</returns>
  public bool Contains(string name, string tableNamespace);

  /// <summary>Copies all the elements of the current `System.Data.DataTableCollection` to a one-dimensional `System.Array`, starting at the specified destination array index.</summary>
  /// <param name="array">The one-dimensional `System.Array` to copy the current `System.Data.DataTableCollection` object's elements into.</param>
  /// <param name="index">The destination `System.Array` index to start copying into.</param>
  public void CopyTo(DataTable[] array, int index);

  /// <summary>Gets the index of the specified `System.Data.DataTable` object.</summary>
  /// <param name="table">The `DataTable` to search for.</param>
  /// <returns>The zero-based index of the table, or -1 if the table is not found in the collection.</returns>
  public int IndexOf(DataTable table);

  /// <summary>Gets the index in the collection of the `System.Data.DataTable` object with the specified name.</summary>
  /// <param name="tableName">The name of the `DataTable` object to look for.</param>
  /// <returns>The zero-based index of the `DataTable` with the specified name, or -1 if the table does not exist in the collection.</returns>
  public int IndexOf(string tableName);

  /// <summary>Gets the index in the collection of the specified `System.Data.DataTable` object.</summary>
  /// <param name="tableName">The name of the `System.Data.DataTable` object to look for.</param>
  /// <param name="tableNamespace">The name of the `System.Data.DataTable` namespace to look in.</param>
  /// <returns>The zero-based index of the `System.Data.DataTable` with the specified name, or -1 if the table does not exist in the collection.</returns>
  public int IndexOf(string tableName, string tableNamespace);

  /// <summary>Removes the specified `System.Data.DataTable` object from the collection.</summary>
  /// <param name="table">The `DataTable` to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The value specified for the table is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The table does not belong to this collection. -or- The table is part of a relationship.</exception>
  public void Remove(DataTable table);

  /// <summary>Removes the `System.Data.DataTable` object with the specified name from the collection.</summary>
  /// <param name="name">The name of the `System.Data.DataTable` object to remove.</param>
  /// <exception cref="T:System.ArgumentException">The collection does not have a table with the specified name.</exception>
  public void Remove(string name);

  /// <summary>Removes the `System.Data.DataTable` object with the specified name from the collection.</summary>
  /// <param name="name">The name of the `System.Data.DataTable` object to remove.</param>
  /// <param name="tableNamespace">The name of the `System.Data.DataTable` namespace to look in.</param>
  /// <exception cref="T:System.ArgumentException">The collection does not have a table with the specified name.</exception>
  public void Remove(string name, string tableNamespace);

  /// <summary>Removes the `System.Data.DataTable` object at the specified index from the collection.</summary>
  /// <param name="index">The index of the `DataTable` to remove.</param>
  /// <exception cref="T:System.ArgumentException">The collection does not have a table at the specified index.</exception>
  public void RemoveAt(int index);
}
