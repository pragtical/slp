using System.Data;

/// <summary>Represents the collection of `System.Data.DataRelation` objects for this `System.Data.DataSet`.</summary>
public class DataRelationCollection : InternalDataCollectionBase {

  /// <summary>Gets the `System.Data.DataRelation` object at the specified index.</summary>
  /// <param name="index">The zero-based index to find.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index value is greater than the number of items in the collection.</exception>
  /// <returns>The `System.Data.DataRelation`, or a null value if the specified `System.Data.DataRelation` does not exist.</returns>
  public DataRelation Item { get; }

  /// <summary>Gets the `System.Data.DataRelation` object specified by name.</summary>
  /// <param name="name">The name of the relation to find.</param>
  /// <returns>The named `System.Data.DataRelation`, or a null value if the specified `System.Data.DataRelation` does not exist.</returns>
  public DataRelation Item { get; }

  /// <summary>Occurs when the collection has changed.</summary>
  public event CollectionChangeEventHandler CollectionChanged;

  /// <summary>Creates a `System.Data.DataRelation` with a specified parent and child column, and adds it to the collection.</summary>
  /// <param name="parentColumn">The parent column of the relation.</param>
  /// <param name="childColumn">The child column of the relation.</param>
  /// <returns>The created relation.</returns>
  public DataRelation Add(DataColumn parentColumn, DataColumn childColumn);

  /// <summary>Creates a `System.Data.DataRelation` with the specified parent and child columns, and adds it to the collection.</summary>
  /// <param name="parentColumns">The parent columns of the relation.</param>
  /// <param name="childColumns">The child columns of the relation.</param>
  /// <exception cref="T:System.ArgumentException">The relation already belongs to this collection, or it belongs to another collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a relation with the same name. (The comparison is not case sensitive.)</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The relation has entered an invalid state since it was created.</exception>
  /// <returns>The created relation.</returns>
  public DataRelation Add(DataColumn[] parentColumns, DataColumn[] childColumns);

  /// <summary>Adds a `System.Data.DataRelation` to the `System.Data.DataRelationCollection`.</summary>
  /// <param name="relation">The `DataRelation` to add to the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">The `relation` parameter is a null value.</exception>
  /// <exception cref="T:System.ArgumentException">The relation already belongs to this collection, or it belongs to another collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a relation with the specified name. (The comparison is not case sensitive.)</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The relation has entered an invalid state since it was created.</exception>
  public void Add(DataRelation relation);

  /// <summary>Creates a `System.Data.DataRelation` with the specified name, and parent and child columns, and adds it to the collection.</summary>
  /// <param name="name">The name of the relation.</param>
  /// <param name="parentColumn">The parent column of the relation.</param>
  /// <param name="childColumn">The child column of the relation.</param>
  /// <returns>The created relation.</returns>
  public DataRelation Add(string name, DataColumn parentColumn, DataColumn childColumn);

  /// <summary>Creates a `System.Data.DataRelation` with the specified name, parent and child columns, with optional constraints according to the value of the `createConstraints` parameter, and adds it to the collection.</summary>
  /// <param name="name">The name of the relation.</param>
  /// <param name="parentColumn">The parent column of the relation.</param>
  /// <param name="childColumn">The child column of the relation.</param>
  /// <param name="createConstraints">`true` to create constraints; otherwise `false`. (The default is `true`).</param>
  /// <returns>The created relation.</returns>
  public DataRelation Add(string name, DataColumn parentColumn, DataColumn childColumn, bool createConstraints);

  /// <summary>Creates a `System.Data.DataRelation` with the specified name and arrays of parent and child columns, and adds it to the collection.</summary>
  /// <param name="name">The name of the `DataRelation` to create.</param>
  /// <param name="parentColumns">An array of parent `System.Data.DataColumn` objects.</param>
  /// <param name="childColumns">An array of child `DataColumn` objects.</param>
  /// <exception cref="T:System.ArgumentNullException">The relation name is a null value.</exception>
  /// <exception cref="T:System.ArgumentException">The relation already belongs to this collection, or it belongs to another collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a relation with the same name. (The comparison is not case sensitive.)</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The relation has entered an invalid state since it was created.</exception>
  /// <returns>The created `DataRelation`.</returns>
  public DataRelation Add(string name, DataColumn[] parentColumns, DataColumn[] childColumns);

  /// <summary>Creates a `System.Data.DataRelation` with the specified name, arrays of parent and child columns, and value specifying whether to create a constraint, and adds it to the collection.</summary>
  /// <param name="name">The name of the `DataRelation` to create.</param>
  /// <param name="parentColumns">An array of parent `System.Data.DataColumn` objects.</param>
  /// <param name="childColumns">An array of child `DataColumn` objects.</param>
  /// <param name="createConstraints">`true` to create a constraint; otherwise `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The relation name is a null value.</exception>
  /// <exception cref="T:System.ArgumentException">The relation already belongs to this collection, or it belongs to another collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a relation with the same name. (The comparison is not case sensitive.)</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The relation has entered an invalid state since it was created.</exception>
  /// <returns>The created relation.</returns>
  public DataRelation Add(string name, DataColumn[] parentColumns, DataColumn[] childColumns, bool createConstraints);

  /// <summary>Copies the elements of the specified `System.Data.DataRelation` array to the end of the collection.</summary>
  /// <param name="relations">The array of `System.Data.DataRelation` objects to add to the collection.</param>
  public void AddRange(DataRelation[] relations);

  /// <summary>Verifies whether the specified `System.Data.DataRelation` can be removed from the collection.</summary>
  /// <param name="relation">The relation to perform the check against.</param>
  /// <returns>`true` if the `System.Data.DataRelation` can be removed; otherwise, `false`.</returns>
  public bool CanRemove(DataRelation relation);

  /// <summary>Clears the collection of any relations.</summary>
  public void Clear();

  /// <summary>Verifies whether a `System.Data.DataRelation` with the specific name (case insensitive) exists in the collection.</summary>
  /// <param name="name">The name of the relation to find.</param>
  /// <returns>`true`, if a relation with the specified name exists; otherwise `false`.</returns>
  public bool Contains(string name);

  /// <summary>Copies the collection of `System.Data.DataRelation` objects starting at the specified index.</summary>
  /// <param name="array">The array of `System.Data.DataRelation` objects to copy the collection to.</param>
  /// <param name="index">The index to start from.</param>
  public void CopyTo(DataRelation[] array, int index);

  /// <summary>Gets the index of the specified `System.Data.DataRelation` object.</summary>
  /// <param name="relation">The relation to search for.</param>
  /// <returns>The 0-based index of the relation, or -1 if the relation is not found in the collection.</returns>
  public int IndexOf(DataRelation relation);

  /// <summary>Gets the index of the `System.Data.DataRelation` specified by name.</summary>
  /// <param name="relationName">The name of the relation to find.</param>
  /// <returns>The zero-based index of the relation with the specified name, or -1 if the relation does not exist in the collection.</returns>
  public int IndexOf(string relationName);

  /// <summary>Removes the specified relation from the collection.</summary>
  /// <param name="relation">The relation to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The relation is a null value.</exception>
  /// <exception cref="T:System.ArgumentException">The relation does not belong to the collection.</exception>
  public void Remove(DataRelation relation);

  /// <summary>Removes the relation with the specified name from the collection.</summary>
  /// <param name="name">The name of the relation to remove.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The collection does not have a relation with the specified name.</exception>
  public void Remove(string name);

  /// <summary>Removes the relation at the specified index from the collection.</summary>
  /// <param name="index">The index of the relation to remove.</param>
  /// <exception cref="T:System.ArgumentException">The collection does not have a relation at the specified index.</exception>
  public void RemoveAt(int index);
}
