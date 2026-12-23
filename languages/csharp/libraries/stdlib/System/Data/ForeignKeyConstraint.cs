using System.Data;

/// <summary>Represents an action restriction enforced on a set of columns in a primary key/foreign key relationship when a value or row is either deleted or updated.</summary>
public class ForeignKeyConstraint : Constraint {

  /// <summary>Indicates the action that should take place across this constraint when `System.Data.DataTable.AcceptChanges` is invoked.</summary>
  /// <returns>One of the `System.Data.AcceptRejectRule` values. Possible values include `None`, and `Cascade`. The default is `None`.</returns>
  public AcceptRejectRule AcceptRejectRule { get; set; }

  /// <summary>Gets the child columns of this constraint.</summary>
  /// <returns>An array of `System.Data.DataColumn` objects that are the child columns of the constraint.</returns>
  public DataColumn[] Columns { get; }

  /// <summary>Gets or sets the action that occurs across this constraint when a row is deleted.</summary>
  /// <returns>One of the `System.Data.Rule` values. The default is `Cascade`.</returns>
  public Rule DeleteRule { get; set; }

  /// <summary>The parent columns of this constraint.</summary>
  /// <returns>An array of `System.Data.DataColumn` objects that are the parent columns of the constraint.</returns>
  public DataColumn[] RelatedColumns { get; }

  /// <summary>Gets the parent table of this constraint.</summary>
  /// <returns>The parent `System.Data.DataTable` of this constraint.</returns>
  public DataTable RelatedTable { get; }

  /// <summary>Gets the child table of this constraint.</summary>
  /// <returns>A `System.Data.DataTable` that is the child table in the constraint.</returns>
  public DataTable Table { get; }

  /// <summary>Gets or sets the action that occurs across this constraint on when a row is updated.</summary>
  /// <returns>One of the `System.Data.Rule` values. The default is `Cascade`.</returns>
  public Rule UpdateRule { get; set; }

  /// <summary>Initializes a new instance of the `System.Data.ForeignKeyConstraint` class with the specified parent and child `System.Data.DataColumn` objects.</summary>
  /// <param name="parentColumn">The parent `System.Data.DataColumn` in the constraint.</param>
  /// <param name="childColumn">The child `System.Data.DataColumn` in the constraint.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the columns is `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The columns have different data types. -Or - The tables don't belong to the same `System.Data.DataSet`.</exception>
  public ForeignKeyConstraint(DataColumn parentColumn, DataColumn childColumn);

  /// <summary>Initializes a new instance of the `System.Data.ForeignKeyConstraint` class with the specified arrays of parent and child `System.Data.DataColumn` objects.</summary>
  /// <param name="parentColumns">An array of parent `System.Data.DataColumn` in the constraint.</param>
  /// <param name="childColumns">An array of child `System.Data.DataColumn` in the constraint.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the columns is `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The columns have different data types. -Or - The tables don't belong to the same `System.Data.DataSet`.</exception>
  public ForeignKeyConstraint(DataColumn[] parentColumns, DataColumn[] childColumns);

  /// <summary>Initializes a new instance of the `System.Data.ForeignKeyConstraint` class with the specified name, parent and child `System.Data.DataColumn` objects.</summary>
  /// <param name="constraintName">The name of the constraint.</param>
  /// <param name="parentColumn">The parent `System.Data.DataColumn` in the constraint.</param>
  /// <param name="childColumn">The child `System.Data.DataColumn` in the constraint.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the columns is `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The columns have different data types. -Or - The tables don't belong to the same `System.Data.DataSet`.</exception>
  public ForeignKeyConstraint(string constraintName, DataColumn parentColumn, DataColumn childColumn);

  /// <summary>Initializes a new instance of the `System.Data.ForeignKeyConstraint` class with the specified name, and arrays of parent and child `System.Data.DataColumn` objects.</summary>
  /// <param name="constraintName">The name of the `System.Data.ForeignKeyConstraint`. If `null` or empty string, a default name will be given when added to the constraints collection.</param>
  /// <param name="parentColumns">An array of parent `System.Data.DataColumn` in the constraint.</param>
  /// <param name="childColumns">An array of child `System.Data.DataColumn` in the constraint.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the columns is `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The columns have different data types. -Or - The tables don't belong to the same `System.Data.DataSet`.</exception>
  public ForeignKeyConstraint(string constraintName, DataColumn[] parentColumns, DataColumn[] childColumns);

  /// <summary>This constructor is provided for design time support in the Visual Studio environment. `System.Data.ForeignKeyConstraint` objects created by using this constructor must then be added to the collection via `System.Data.ConstraintCollection.AddRange(System.Data.Constraint[])`. Tables and columns with the specified names must exist at the time the method is called, or if `System.Data.DataTable.BeginInit` has been called prior to calling this constructor, the tables and columns with the specified names must exist at the time that `System.Data.DataTable.EndInit` is called.</summary>
  /// <param name="constraintName">The name of the constraint.</param>
  /// <param name="parentTableName">The name of the parent `System.Data.DataTable` that contains parent `System.Data.DataColumn` objects in the constraint.</param>
  /// <param name="parentTableNamespace">The name of the `System.Data.DataTable.Namespace`.</param>
  /// <param name="parentColumnNames">An array of the names of parent `System.Data.DataColumn` objects in the constraint.</param>
  /// <param name="childColumnNames">An array of the names of child `System.Data.DataColumn` objects in the constraint.</param>
  /// <param name="acceptRejectRule">One of the `System.Data.AcceptRejectRule` values. Possible values include `None`, `Cascade`, and `Default`.</param>
  /// <param name="deleteRule">One of the `System.Data.Rule` values to use when a row is deleted. The default is `Cascade`. Possible values include: `None`, `Cascade`, `SetNull`, `SetDefault`, and `Default`.</param>
  /// <param name="updateRule">One of the `System.Data.Rule` values to use when a row is updated. The default is `Cascade`. Possible values include: `None`, `Cascade`, `SetNull`, `SetDefault`, and `Default`.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the columns is `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The columns have different data types. -Or - The tables don't belong to the same `System.Data.DataSet`.</exception>
  public ForeignKeyConstraint(string constraintName, string parentTableName, string parentTableNamespace, string[] parentColumnNames, string[] childColumnNames, AcceptRejectRule acceptRejectRule, Rule deleteRule, Rule updateRule);

  /// <summary>This constructor is provided for design time support in the Visual Studio environment. `System.Data.ForeignKeyConstraint` objects created by using this constructor must then be added to the collection via `System.Data.ConstraintCollection.AddRange(System.Data.Constraint[])`. Tables and columns with the specified names must exist at the time the method is called, or if `System.Data.DataTable.BeginInit` has been called prior to calling this constructor, the tables and columns with the specified names must exist at the time that `System.Data.DataTable.EndInit` is called.</summary>
  /// <param name="constraintName">The name of the constraint.</param>
  /// <param name="parentTableName">The name of the parent `System.Data.DataTable` that contains parent `System.Data.DataColumn` objects in the constraint.</param>
  /// <param name="parentColumnNames">An array of the names of parent `System.Data.DataColumn` objects in the constraint.</param>
  /// <param name="childColumnNames">An array of the names of child `System.Data.DataColumn` objects in the constraint.</param>
  /// <param name="acceptRejectRule">One of the `System.Data.AcceptRejectRule` values. Possible values include `None`, `Cascade`, and `Default`.</param>
  /// <param name="deleteRule">One of the `System.Data.Rule` values to use when a row is deleted. The default is `Cascade`. Possible values include: `None`, `Cascade`, `SetNull`, `SetDefault`, and `Default`.</param>
  /// <param name="updateRule">One of the `System.Data.Rule` values to use when a row is updated. The default is `Cascade`. Possible values include: `None`, `Cascade`, `SetNull`, `SetDefault`, and `Default`.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the columns is `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The columns have different data types. -Or - The tables don't belong to the same `System.Data.DataSet`.</exception>
  public ForeignKeyConstraint(string constraintName, string parentTableName, string[] parentColumnNames, string[] childColumnNames, AcceptRejectRule acceptRejectRule, Rule deleteRule, Rule updateRule);

  /// <summary>Gets a value indicating whether the current `System.Data.ForeignKeyConstraint` is identical to the specified object.</summary>
  /// <param name="key">The object to which this `System.Data.ForeignKeyConstraint` is compared. Two `System.Data.ForeignKeyConstraint` are equal if they constrain the same columns.</param>
  /// <returns>`true`, if the objects are identical; otherwise, `false`.</returns>
  public bool Equals(object key);

  /// <summary>Gets the hash code of this instance of the `System.Data.ForeignKeyConstraint` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
