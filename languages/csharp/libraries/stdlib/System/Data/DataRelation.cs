using System.Data;

/// <summary>Represents a parent/child relationship between two `System.Data.DataTable` objects.</summary>
public class DataRelation {

  /// <summary>Gets the child `System.Data.DataColumn` objects of this relation.</summary>
  /// <returns>An array of `System.Data.DataColumn` objects.</returns>
  public DataColumn[] ChildColumns { get; }

  /// <summary>Gets the `System.Data.ForeignKeyConstraint` for the relation.</summary>
  /// <returns>A `ForeignKeyConstraint`.</returns>
  public ForeignKeyConstraint ChildKeyConstraint { get; }

  /// <summary>Gets the child table of this relation.</summary>
  /// <returns>A `System.Data.DataTable` that is the child table of the relation.</returns>
  public DataTable ChildTable { get; }

  /// <summary>Gets the `System.Data.DataSet` to which the `System.Data.DataRelation` belongs.</summary>
  /// <returns>A `System.Data.DataSet` to which the `System.Data.DataRelation` belongs.</returns>
  public DataSet DataSet { get; }

  /// <summary>Gets the collection that stores customized properties.</summary>
  /// <returns>A `System.Data.PropertyCollection` that contains customized properties.</returns>
  public PropertyCollection ExtendedProperties { get; }

  /// <summary>Gets or sets a value that indicates whether `System.Data.DataRelation` objects are nested.</summary>
  /// <returns>`true`, if `System.Data.DataRelation` objects are nested; otherwise, `false`.</returns>
  public bool Nested { get; set; }

  /// <summary>Gets an array of `System.Data.DataColumn` objects that are the parent columns of this `System.Data.DataRelation`.</summary>
  /// <returns>An array of `System.Data.DataColumn` objects that are the parent columns of this `System.Data.DataRelation`.</returns>
  public DataColumn[] ParentColumns { get; }

  /// <summary>Gets the `System.Data.UniqueConstraint` that guarantees that values in the parent column of a `System.Data.DataRelation` are unique.</summary>
  /// <returns>A `System.Data.UniqueConstraint` that makes sure that values in a parent column are unique.</returns>
  public UniqueConstraint ParentKeyConstraint { get; }

  /// <summary>Gets the parent `System.Data.DataTable` of this `System.Data.DataRelation`.</summary>
  /// <returns>A `System.Data.DataTable` that is the parent table of this relation.</returns>
  public DataTable ParentTable { get; }

  /// <summary>Gets or sets the name used to retrieve a `System.Data.DataRelation` from the `System.Data.DataRelationCollection`.</summary>
  /// <exception cref="T:System.ArgumentException">`null` or empty string ("") was passed into a `System.Data.DataColumn` that is a `System.Data.DataRelation`.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The `System.Data.DataRelation` belongs to a collection that already contains a `System.Data.DataRelation` with the same name.</exception>
  /// <returns>The name of the a `System.Data.DataRelation`.</returns>
  public string RelationName { get; set; }

  /// <summary>Initializes a new instance of the `System.Data.DataRelation` class using the specified `System.Data.DataRelation` name, and parent and child `System.Data.DataColumn` objects.</summary>
  /// <param name="relationName">The name of the `System.Data.DataRelation`. If `null` or an empty string (""), a default name will be given when the created object is added to the `System.Data.DataRelationCollection`.</param>
  /// <param name="parentColumn">The parent `System.Data.DataColumn` in the relationship.</param>
  /// <param name="childColumn">The child `System.Data.DataColumn` in the relationship.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the `System.Data.DataColumn` objects contains `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The columns have different data types -Or- The tables do not belong to the same `System.Data.DataSet`.</exception>
  public DataRelation(string relationName, DataColumn parentColumn, DataColumn childColumn);

  /// <summary>Initializes a new instance of the `System.Data.DataRelation` class using the specified name, parent and child `System.Data.DataColumn` objects, and a value that indicates whether to create constraints.</summary>
  /// <param name="relationName">The name of the relation. If `null` or an empty string (""), a default name will be given when the created object is added to the `System.Data.DataRelationCollection`.</param>
  /// <param name="parentColumn">The parent `System.Data.DataColumn` in the relation.</param>
  /// <param name="childColumn">The child `System.Data.DataColumn` in the relation.</param>
  /// <param name="createConstraints">A value that indicates whether constraints are created. `true`, if constraints are created. Otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the `System.Data.DataColumn` objects contains `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The columns have different data types -Or- The tables do not belong to the same `System.Data.DataSet`.</exception>
  public DataRelation(string relationName, DataColumn parentColumn, DataColumn childColumn, bool createConstraints);

  /// <summary>Initializes a new instance of the `System.Data.DataRelation` class using the specified `System.Data.DataRelation` name and matched arrays of parent and child `System.Data.DataColumn` objects.</summary>
  /// <param name="relationName">The name of the relation. If `null` or an empty string (""), a default name will be given when the created object is added to the `System.Data.DataRelationCollection`.</param>
  /// <param name="parentColumns">An array of parent `System.Data.DataColumn` objects.</param>
  /// <param name="childColumns">An array of child `System.Data.DataColumn` objects.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the `System.Data.DataColumn` objects contains `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The `System.Data.DataColumn` objects have different data types -Or- One or both of the arrays are not composed of distinct columns from the same table. -Or- The tables do not belong to the same `System.Data.DataSet`.</exception>
  public DataRelation(string relationName, DataColumn[] parentColumns, DataColumn[] childColumns);

  /// <summary>Initializes a new instance of the `System.Data.DataRelation` class using the specified name, matched arrays of parent and child `System.Data.DataColumn` objects, and value that indicates whether to create constraints.</summary>
  /// <param name="relationName">The name of the relation. If `null` or an empty string (""), a default name will be given when the created object is added to the `System.Data.DataRelationCollection`.</param>
  /// <param name="parentColumns">An array of parent `System.Data.DataColumn` objects.</param>
  /// <param name="childColumns">An array of child `System.Data.DataColumn` objects.</param>
  /// <param name="createConstraints">A value that indicates whether to create constraints. `true`, if constraints are created. Otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the `System.Data.DataColumn` objects is `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The columns have different data types -Or- The tables do not belong to the same `System.Data.DataSet`.</exception>
  public DataRelation(string relationName, DataColumn[] parentColumns, DataColumn[] childColumns, bool createConstraints);

  /// <summary>This constructor is provided for design time support in the Visual Studio environment.</summary>
  /// <param name="relationName">The name of the `System.Data.DataRelation`. If `null` or an empty string (""), a default name will be given when the created object is added to the `System.Data.DataRelationCollection`.</param>
  /// <param name="parentTableName">The name of the `System.Data.DataTable` that is the parent table of the relation.</param>
  /// <param name="parentTableNamespace">The name of the parent table namespace.</param>
  /// <param name="childTableName">The name of the `System.Data.DataTable` that is the child table of the relation.</param>
  /// <param name="childTableNamespace">The name of the child table namespace.</param>
  /// <param name="parentColumnNames">An array of `System.Data.DataColumn` object names in the parent `System.Data.DataTable` of the relation.</param>
  /// <param name="childColumnNames">An array of `System.Data.DataColumn` object names in the child `System.Data.DataTable` of the relation.</param>
  /// <param name="nested">A value that indicates whether relationships are nested.</param>
  public DataRelation(string relationName, string parentTableName, string parentTableNamespace, string childTableName, string childTableNamespace, string[] parentColumnNames, string[] childColumnNames, bool nested);

  /// <summary>This constructor is provided for design time support in the Visual Studio environment.</summary>
  /// <param name="relationName">The name of the relation. If `null` or an empty string (""), a default name will be given when the created object is added to the `System.Data.DataRelationCollection`.</param>
  /// <param name="parentTableName">The name of the `System.Data.DataTable` that is the parent table of the relation.</param>
  /// <param name="childTableName">The name of the `System.Data.DataTable` that is the child table of the relation.</param>
  /// <param name="parentColumnNames">An array of `System.Data.DataColumn` object names in the parent `System.Data.DataTable` of the relation.</param>
  /// <param name="childColumnNames">An array of `System.Data.DataColumn` object names in the child `System.Data.DataTable` of the relation.</param>
  /// <param name="nested">A value that indicates whether relationships are nested.</param>
  public DataRelation(string relationName, string parentTableName, string childTableName, string[] parentColumnNames, string[] childColumnNames, bool nested);

  /// <summary>Gets the `System.Data.DataRelation.RelationName`, if one exists.</summary>
  /// <returns>The value of the `System.Data.DataRelation.RelationName` property.</returns>
  public string ToString();
}
