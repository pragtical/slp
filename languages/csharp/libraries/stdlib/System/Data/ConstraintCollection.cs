using System.Data;

/// <summary>Represents a collection of constraints for a `System.Data.DataTable`.</summary>
public class ConstraintCollection : InternalDataCollectionBase {

  /// <summary>Gets the `System.Data.Constraint` from the collection at the specified index.</summary>
  /// <param name="index">The index of the constraint to return.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The index value is greater than the number of items in the collection.</exception>
  /// <returns>The `System.Data.Constraint` at the specified index.</returns>
  public Constraint Item { get; }

  /// <summary>Gets the `System.Data.Constraint` from the collection with the specified name.</summary>
  /// <param name="name">The `System.Data.Constraint.ConstraintName` of the constraint to return.</param>
  /// <returns>The `System.Data.Constraint` with the specified name; otherwise a null value if the `System.Data.Constraint` does not exist.</returns>
  public Constraint Item { get; }

  /// <summary>Occurs whenever the `System.Data.ConstraintCollection` is changed because of `System.Data.Constraint` objects being added or removed.</summary>
  public event CollectionChangeEventHandler CollectionChanged;

  /// <summary>Adds the specified `System.Data.Constraint` object to the collection.</summary>
  /// <param name="constraint">The `Constraint` to add.</param>
  /// <exception cref="T:System.ArgumentNullException">The `constraint` argument is null.</exception>
  /// <exception cref="T:System.ArgumentException">The constraint already belongs to this collection, or belongs to another collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a constraint with the same name. (The comparison is not case-sensitive.)</exception>
  public void Add(Constraint constraint);

  /// <summary>Constructs a new `System.Data.UniqueConstraint` with the specified name, `System.Data.DataColumn`, and value that indicates whether the column is a primary key, and adds it to the collection.</summary>
  /// <param name="name">The name of the `UniqueConstraint`.</param>
  /// <param name="column">The `System.Data.DataColumn` to which the constraint applies.</param>
  /// <param name="primaryKey">Specifies whether the column should be the primary key. If `true`, the column will be a primary key column.</param>
  /// <exception cref="T:System.ArgumentException">The constraint already belongs to this collection. -Or- The constraint belongs to another collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a constraint with the specified name. (The comparison is not case-sensitive.)</exception>
  /// <returns>A new `UniqueConstraint`.</returns>
  public Constraint Add(string name, DataColumn column, bool primaryKey);

  /// <summary>Constructs a new `System.Data.ForeignKeyConstraint` with the specified name, parent column, and child column, and adds the constraint to the collection.</summary>
  /// <param name="name">The name of the `System.Data.ForeignKeyConstraint`.</param>
  /// <param name="primaryKeyColumn">The primary key, or parent, `System.Data.DataColumn`.</param>
  /// <param name="foreignKeyColumn">The foreign key, or child, `System.Data.DataColumn`.</param>
  /// <returns>A new `ForeignKeyConstraint`.</returns>
  public Constraint Add(string name, DataColumn primaryKeyColumn, DataColumn foreignKeyColumn);

  /// <summary>Constructs a new `System.Data.UniqueConstraint` with the specified name, array of `System.Data.DataColumn` objects, and value that indicates whether the column is a primary key, and adds it to the collection.</summary>
  /// <param name="name">The name of the `System.Data.UniqueConstraint`.</param>
  /// <param name="columns">An array of `System.Data.DataColumn` objects to which the constraint applies.</param>
  /// <param name="primaryKey">Specifies whether the column should be the primary key. If `true`, the column will be a primary key column.</param>
  /// <exception cref="T:System.ArgumentException">The constraint already belongs to this collection. -Or- The constraint belongs to another collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The collection already has a constraint with the specified name. (The comparison is not case-sensitive.)</exception>
  /// <returns>A new `UniqueConstraint`.</returns>
  public Constraint Add(string name, DataColumn[] columns, bool primaryKey);

  /// <summary>Constructs a new `System.Data.ForeignKeyConstraint`, with the specified arrays of parent columns and child columns, and adds the constraint to the collection.</summary>
  /// <param name="name">The name of the `System.Data.ForeignKeyConstraint`.</param>
  /// <param name="primaryKeyColumns">An array of `System.Data.DataColumn` objects that are the primary key, or parent, columns.</param>
  /// <param name="foreignKeyColumns">An array of `System.Data.DataColumn` objects that are the foreign key, or child, columns.</param>
  /// <returns>A new `ForeignKeyConstraint`.</returns>
  public Constraint Add(string name, DataColumn[] primaryKeyColumns, DataColumn[] foreignKeyColumns);

  /// <summary>Copies the elements of the specified `System.Data.ConstraintCollection` array to the end of the collection.</summary>
  /// <param name="constraints">An array of `System.Data.ConstraintCollection` objects to add to the collection.</param>
  public void AddRange(Constraint[] constraints);

  /// <summary>Indicates whether a `System.Data.Constraint` can be removed.</summary>
  /// <param name="constraint">The `System.Data.Constraint` to be tested for removal from the collection.</param>
  /// <returns>`true` if the `System.Data.Constraint` can be removed from collection; otherwise, `false`.</returns>
  public bool CanRemove(Constraint constraint);

  /// <summary>Clears the collection of any `System.Data.Constraint` objects.</summary>
  public void Clear();

  /// <summary>Indicates whether the `System.Data.Constraint` object specified by name exists in the collection.</summary>
  /// <param name="name">The `System.Data.Constraint.ConstraintName` of the constraint.</param>
  /// <returns>`true` if the collection contains the specified constraint; otherwise, `false`.</returns>
  public bool Contains(string name);

  /// <summary>Copies the collection objects to a one-dimensional `System.Array` instance starting at the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the values copied from the collection.</param>
  /// <param name="index">The index of the array at which to start inserting.</param>
  public void CopyTo(Constraint[] array, int index);

  /// <summary>Gets the index of the specified `System.Data.Constraint`.</summary>
  /// <param name="constraint">The `System.Data.Constraint` to search for.</param>
  /// <returns>The zero-based index of the `System.Data.Constraint` if it is in the collection; otherwise, -1.</returns>
  public int IndexOf(Constraint constraint);

  /// <summary>Gets the index of the `System.Data.Constraint` specified by name.</summary>
  /// <param name="constraintName">The name of the `System.Data.Constraint`.</param>
  /// <returns>The index of the `System.Data.Constraint` if it is in the collection; otherwise, -1.</returns>
  public int IndexOf(string constraintName);

  /// <summary>Removes the specified `System.Data.Constraint` from the collection.</summary>
  /// <param name="constraint">The `System.Data.Constraint` to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">The `constraint` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The constraint does not belong to the collection.</exception>
  public void Remove(Constraint constraint);

  /// <summary>Removes the `System.Data.Constraint` object specified by name from the collection.</summary>
  /// <param name="name">The name of the `System.Data.Constraint` to remove.</param>
  public void Remove(string name);

  /// <summary>Removes the `System.Data.Constraint` object at the specified index from the collection.</summary>
  /// <param name="index">The index of the `System.Data.Constraint` to remove.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The collection does not have a constraint at this index.</exception>
  public void RemoveAt(int index);
}
