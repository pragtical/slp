using System.Data.Common;

/// <summary>Represents a column within a data source.</summary>
public class DbColumn {

  /// <summary>Gets a nullable boolean value that indicates whether `DBNull` values are allowed in this column, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether `DBNull` values are allowed in this column, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if `DBNull` values are allowed in this column; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> AllowDBNull { get; }

  /// <summary>Gets the catalog name associated with the data source; otherwise, `null` if no value is set. Can be set to either the catalog name or `null` when overridden in a derived class.</summary>
  /// <returns>The catalog name associated with the data source; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public string BaseCatalogName { get; }

  /// <summary>Gets the base column name; otherwise, `null` if no value is set. Can be set to either the column name or `null` when overridden in a derived class.</summary>
  /// <returns>The base column name; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public string BaseColumnName { get; }

  /// <summary>Gets the schema name associated with the data source; otherwise, `null` if no value is set. Can be set to either the schema name or `null` when overridden in a derived class.</summary>
  /// <returns>The schema name associated with the data source; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public string BaseSchemaName { get; }

  /// <summary>Gets the server name associated with the column; otherwise, `null` if no value is set. Can be set to either the server name or `null` when overridden in a derived class.</summary>
  /// <returns>The server name associated with the column; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public string BaseServerName { get; }

  /// <summary>Gets the table name in the schema; otherwise, `null` if no value is set. Can be set to either the table name or `null` when overridden in a derived class.</summary>
  /// <returns>The table name in the schema; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public string BaseTableName { get; }

  /// <summary>Gets the name of the column. Can be set to the column name when overridden in a derived class.</summary>
  /// <returns>The name of the column.</returns>
  public string ColumnName { get; }

  /// <summary>Gets the column position (ordinal) in the datasource row; otherwise, `null` if no value is set. Can be set to either an `int32` value to specify the column position or `null` when overridden in a derived class.</summary>
  /// <returns>An `int32` value for column ordinal; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public Nullable<int> ColumnOrdinal { get; }

  /// <summary>Gets the column size; otherwise, `null` if no value is set. Can be set to either an `int32` value to specify the column size or `null` when overridden in a derived class.</summary>
  /// <returns>An `int32` value for column size; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public Nullable<int> ColumnSize { get; }

  /// <summary>Gets the type of data stored in the column. Can be set to a `System.Type` object that represents the type of data in the column when overridden in a derived class.</summary>
  /// <returns>A `System.Type` object that represents the type of data the column contains.</returns>
  public Type DataType { get; }

  /// <summary>Gets the name of the data type; otherwise, `null` if no value is set. Can be set to either the data type name or `null` when overridden in a derived class.</summary>
  /// <returns>The name of the data type; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public string DataTypeName { get; }

  /// <summary>Gets a nullable boolean value that indicates whether this column is aliased, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether this column is aliased, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if this column is aliased; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> IsAliased { get; }

  /// <summary>Gets a nullable boolean value that indicates whether values in this column are automatically incremented, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether values in this column are automatically incremented, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if values in this column are automatically incremented; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> IsAutoIncrement { get; }

  /// <summary>Gets a nullable boolean value that indicates whether this column is an expression, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether this column is an expression, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if this column is an expression; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> IsExpression { get; }

  /// <summary>Gets a nullable boolean value that indicates whether this column is hidden, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether this column is hidden, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if this column is hidden; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> IsHidden { get; }

  /// <summary>Gets a nullable boolean value that indicates whether this column is an identity, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether this column is an identity, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if this column is an identity; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> IsIdentity { get; }

  /// <summary>Gets a nullable boolean value that indicates whether this column is a key, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether this column is a key, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if this column is a key; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> IsKey { get; }

  /// <summary>Gets a nullable boolean value that indicates whether this column contains long data, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether this column contains long data, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if this column contains long data; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> IsLong { get; }

  /// <summary>Gets a nullable boolean value that indicates whether this column is read-only, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether this column is read-only, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if this column is read-only; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> IsReadOnly { get; }

  /// <summary>Gets a nullable boolean value that indicates whether a unique constraint applies to this column, or returns `null` if no value is set. Can be set to either `true` or `false` indicating whether a unique constraint applies to this column, or `null` (`Nothing` in Visual Basic) when overridden in a derived class.</summary>
  /// <returns>Returns `true` if a unique constraint applies to this column; otherwise, `false`. If no value is set, returns a null reference (`Nothing` in Visual Basic).</returns>
  public Nullable<bool> IsUnique { get; }

  /// <summary>Gets the object based on the column property name.</summary>
  /// <param name="property">The column property name.</param>
  /// <returns>The object based on the column property name.</returns>
  public object Item { get; }

  /// <summary>Gets the numeric precision of the column data; otherwise, `null` if no value is set. Can be set to either an `int32` value to specify the numeric precision of the column data or `null` when overridden in a derived class.</summary>
  /// <returns>An `int32` value that specifies the precision of the column data, if the data is numeric; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public Nullable<int> NumericPrecision { get; }

  /// <summary>Gets a nullable `int32` value that either returns `null` or the numeric scale of the column data. Can be set to either `null` or an `int32` value for the numeric scale of the column data when overridden in a derived class.</summary>
  /// <returns>A null reference (`Nothing` in Visual Basic) if no value is set; otherwise, a `int32` value that specifies the scale of the column data, if the data is numeric.</returns>
  public Nullable<int> NumericScale { get; }

  /// <summary>Gets the assembly-qualified name of the `System.Type` object that represents the type of data in the column; otherwise, `null` if no value is set. Can be set to either the assembly-qualified name or `null` when overridden in a derived class.</summary>
  /// <returns>The assembly-qualified name of the `System.Type` object that represents the type of data in the column; otherwise, a null reference (`Nothing` in Visual Basic) if no value is set.</returns>
  public string UdtAssemblyQualifiedName { get; }
}
