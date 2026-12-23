using System.Data;

/// <summary>Represents a restriction on a set of columns in which all values must be unique.</summary>
public class UniqueConstraint : Constraint {

  /// <summary>Gets the array of columns that this constraint affects.</summary>
  /// <returns>An array of `System.Data.DataColumn` objects.</returns>
  public DataColumn[] Columns { get; }

  /// <summary>Gets a value indicating whether or not the constraint is on a primary key.</summary>
  /// <returns>`true`, if the constraint is on a primary key; otherwise, `false`.</returns>
  public bool IsPrimaryKey { get; }

  /// <summary>Gets the table to which this constraint belongs.</summary>
  /// <returns>The `System.Data.DataTable` to which the constraint belongs.</returns>
  public DataTable Table { get; }

  /// <summary>Initializes a new instance of the `System.Data.UniqueConstraint` class with the specified `System.Data.DataColumn`.</summary>
  /// <param name="column">The `System.Data.DataColumn` to constrain.</param>
  public UniqueConstraint(DataColumn column);

  /// <summary>Initializes a new instance of the `System.Data.UniqueConstraint` class with the `System.Data.DataColumn` to constrain, and a value specifying whether the constraint is a primary key.</summary>
  /// <param name="column">The `System.Data.DataColumn` to constrain.</param>
  /// <param name="isPrimaryKey">`true` to indicate that the constraint is a primary key; otherwise, `false`.</param>
  public UniqueConstraint(DataColumn column, bool isPrimaryKey);

  /// <summary>Initializes a new instance of the `System.Data.UniqueConstraint` class with the given array of `System.Data.DataColumn` objects.</summary>
  /// <param name="columns">The array of `System.Data.DataColumn` objects to constrain.</param>
  public UniqueConstraint(DataColumn[] columns);

  /// <summary>Initializes a new instance of the `System.Data.UniqueConstraint` class with an array of `System.Data.DataColumn` objects to constrain, and a value specifying whether the constraint is a primary key.</summary>
  /// <param name="columns">An array of `System.Data.DataColumn` objects to constrain.</param>
  /// <param name="isPrimaryKey">`true` to indicate that the constraint is a primary key; otherwise, `false`.</param>
  public UniqueConstraint(DataColumn[] columns, bool isPrimaryKey);

  /// <summary>Initializes a new instance of the `System.Data.UniqueConstraint` class with the specified name and `System.Data.DataColumn`.</summary>
  /// <param name="name">The name of the constraint.</param>
  /// <param name="column">The `System.Data.DataColumn` to constrain.</param>
  public UniqueConstraint(string name, DataColumn column);

  /// <summary>Initializes a new instance of the `System.Data.UniqueConstraint` class with the specified name, the `System.Data.DataColumn` to constrain, and a value specifying whether the constraint is a primary key.</summary>
  /// <param name="name">The name of the constraint.</param>
  /// <param name="column">The `System.Data.DataColumn` to constrain.</param>
  /// <param name="isPrimaryKey">`true` to indicate that the constraint is a primary key; otherwise, `false`.</param>
  public UniqueConstraint(string name, DataColumn column, bool isPrimaryKey);

  /// <summary>Initializes a new instance of the `System.Data.UniqueConstraint` class with the specified name and array of `System.Data.DataColumn` objects.</summary>
  /// <param name="name">The name of the constraint.</param>
  /// <param name="columns">The array of `System.Data.DataColumn` objects to constrain.</param>
  public UniqueConstraint(string name, DataColumn[] columns);

  /// <summary>Initializes a new instance of the `System.Data.UniqueConstraint` class with the specified name, an array of `System.Data.DataColumn` objects to constrain, and a value specifying whether the constraint is a primary key.</summary>
  /// <param name="name">The name of the constraint.</param>
  /// <param name="columns">An array of `System.Data.DataColumn` objects to constrain.</param>
  /// <param name="isPrimaryKey">`true` to indicate that the constraint is a primary key; otherwise, `false`.</param>
  public UniqueConstraint(string name, DataColumn[] columns, bool isPrimaryKey);

  /// <summary>Initializes a new instance of the `System.Data.UniqueConstraint` class with the specified name, an array of `System.Data.DataColumn` objects to constrain, and a value specifying whether the constraint is a primary key.</summary>
  /// <param name="name">The name of the constraint.</param>
  /// <param name="columnNames">An array of `System.Data.DataColumn` objects to constrain.</param>
  /// <param name="isPrimaryKey">`true` to indicate that the constraint is a primary key; otherwise, `false`.</param>
  public UniqueConstraint(string name, string[] columnNames, bool isPrimaryKey);

  /// <summary>Compares this constraint to a second to determine if both are identical.</summary>
  /// <param name="key2">The object to which this `System.Data.UniqueConstraint` is compared.</param>
  /// <returns>`true`, if the constraints are equal; otherwise, `false`.</returns>
  public bool Equals(object key2);

  /// <summary>Gets the hash code of this instance of the `System.Data.UniqueConstraint` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
