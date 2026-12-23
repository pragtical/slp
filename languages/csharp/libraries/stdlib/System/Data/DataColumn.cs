using System.Data;

/// <summary>Represents the schema of a column in a `System.Data.DataTable`.</summary>
public class DataColumn : MarshalByValueComponent {

  /// <summary>Gets or sets a value that indicates whether null values are allowed in this column for rows that belong to the table.</summary>
  /// <returns>`true` if null values are allowed; otherwise, `false`. The default is `true`.</returns>
  public bool AllowDBNull { get; set; }

  /// <summary>Gets or sets a value that indicates whether the column automatically increments the value of the column for new rows added to the table.</summary>
  /// <exception cref="T:System.ArgumentException">The column is a computed column.</exception>
  /// <returns>`true` if the value of the column increments automatically; otherwise, `false`. The default is `false`.</returns>
  public bool AutoIncrement { get; set; }

  /// <summary>Gets or sets the starting value for a column that has its `System.Data.DataColumn.AutoIncrement` property set to `true`. The default is 0.</summary>
  /// <returns>The starting value for the `System.Data.DataColumn.AutoIncrement` feature.</returns>
  public long AutoIncrementSeed { get; set; }

  /// <summary>Gets or sets the increment used by a column with its `System.Data.DataColumn.AutoIncrement` property set to `true`.</summary>
  /// <exception cref="T:System.ArgumentException">The value set is zero.</exception>
  /// <returns>The number by which the value of the column is automatically incremented. The default is 1.</returns>
  public long AutoIncrementStep { get; set; }

  /// <summary>Gets or sets the caption for the column.</summary>
  /// <returns>The caption of the column. If not set, returns the `System.Data.DataColumn.ColumnName` value.</returns>
  public string Caption { get; set; }

  /// <summary>Gets or sets the `System.Data.MappingType` of the column.</summary>
  /// <returns>One of the `System.Data.MappingType` values.</returns>
  public MappingType ColumnMapping { get; set; }

  /// <summary>Gets or sets the name of the column in the `System.Data.DataColumnCollection`.</summary>
  /// <exception cref="T:System.ArgumentException">The property is set to `null` or an empty string and the column belongs to a collection.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">A column with the same name already exists in the collection. The name comparison is not case sensitive.</exception>
  /// <returns>The name of the column.</returns>
  public string ColumnName { get; set; }

  /// <summary>Gets or sets the `DateTimeMode` for the column.</summary>
  /// <returns>The `System.Data.DataSetDateTime` for the specified column.</returns>
  public DataSetDateTime DateTimeMode { get; set; }

  /// <summary>Gets or sets the expression used to filter rows, calculate the values in a column, or create an aggregate column.</summary>
  /// <exception cref="T:System.ArgumentException">The `System.Data.DataColumn.AutoIncrement` or `System.Data.DataColumn.Unique` property is set to `true`.</exception>
  /// <exception cref="T:System.FormatException">When you are using the CONVERT function, the expression evaluates to a string, but the string does not contain a representation that can be converted to the type parameter.</exception>
  /// <exception cref="T:System.InvalidCastException">When you are using the CONVERT function, the requested cast is not possible. See the Conversion function in the following section for detailed information about possible casts.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">When you use the SUBSTRING function, the start argument is out of range. -Or- When you use the SUBSTRING function, the length argument is out of range.</exception>
  /// <exception cref="T:System.Exception">When you use the LEN function or the TRIM function, the expression does not evaluate to a string. This includes expressions that evaluate to `System.Char`.</exception>
  /// <returns>An expression to calculate the value of a column, or create an aggregate column. The return type of an expression is determined by the `System.Data.DataColumn.DataType` of the column.</returns>
  public string Expression { get; set; }

  /// <summary>Gets the collection of custom user information associated with a `System.Data.DataColumn`.</summary>
  /// <returns>A `System.Data.PropertyCollection` of custom information.</returns>
  public PropertyCollection ExtendedProperties { get; }

  /// <summary>Gets or sets the maximum length of a text column.</summary>
  /// <returns>The maximum length of the column in characters. If the column has no maximum length, the value is -1 (default).</returns>
  public int MaxLength { get; set; }

  /// <summary>Gets or sets the namespace of the `System.Data.DataColumn`.</summary>
  /// <exception cref="T:System.ArgumentException">The namespace already has data.</exception>
  /// <returns>The namespace of the `System.Data.DataColumn`.</returns>
  public string Namespace { get; set; }

  /// <summary>Gets the (zero-based) position of the column in the `System.Data.DataColumnCollection` collection.</summary>
  /// <returns>The position of the column. Gets -1 if the column is not a member of a collection.</returns>
  public int Ordinal { get; }

  /// <summary>Gets or sets an XML prefix that aliases the namespace of the `System.Data.DataTable`.</summary>
  /// <returns>The XML prefix for the `System.Data.DataTable` namespace.</returns>
  public string Prefix { get; set; }

  /// <summary>Gets or sets a value that indicates whether the column allows for changes as soon as a row has been added to the table.</summary>
  /// <exception cref="T:System.ArgumentException">The property is set to `false` on a computed column.</exception>
  /// <returns>`true` if the column is read only; otherwise, `false`. The default is `false`.</returns>
  public bool ReadOnly { get; set; }

  /// <summary>Gets the `System.Data.DataTable` to which the column belongs to.</summary>
  /// <returns>The `System.Data.DataTable` that the `System.Data.DataColumn` belongs to.</returns>
  public DataTable Table { get; }

  /// <summary>Gets or sets a value that indicates whether the values in each row of the column must be unique.</summary>
  /// <exception cref="T:System.ArgumentException">The column is a calculated column.</exception>
  /// <returns>`true` if the value must be unique; otherwise, `false`. The default is `false`.</returns>
  public bool Unique { get; set; }

  /// <summary>Gets or sets the type of data stored in the column.</summary>
  /// <exception cref="T:System.ArgumentException">The column already has data stored.</exception>
  /// <returns>A `System.Type` object that represents the column data type.</returns>
  public Type DataType { get; set; }

  /// <summary>Gets or sets the default value for the column when you are creating new rows.</summary>
  /// <exception cref="T:System.InvalidCastException">When you are adding a row, the default value is not an instance of the column's data type.</exception>
  /// <returns>A value appropriate to the column's `System.Data.DataColumn.DataType`.</returns>
  public object DefaultValue { get; set; }

  /// <summary>Initializes a new instance of the `System.Data.DataColumn` class as type string.</summary>
  public DataColumn();

  /// <summary>Initializes a new instance of the `System.Data.DataColumn` class, as type string, using the specified column name.</summary>
  /// <param name="columnName">A string that represents the name of the column to be created. If set to `null` or an empty string (""), a default name will be specified when added to the columns collection.</param>
  public DataColumn(string columnName);

  /// <summary>Initializes a new instance of the `System.Data.DataColumn` class using the specified column name and data type.</summary>
  /// <param name="columnName">A string that represents the name of the column to be created. If set to `null` or an empty string (""), a default name will be specified when added to the columns collection.</param>
  /// <param name="dataType">A supported `System.Data.DataColumn.DataType`.</param>
  /// <exception cref="T:System.ArgumentNullException">No `dataType` was specified.</exception>
  public DataColumn(string columnName, Type dataType);

  /// <summary>Initializes a new instance of the `System.Data.DataColumn` class using the specified name, data type, and expression.</summary>
  /// <param name="columnName">A string that represents the name of the column to be created. If set to `null` or an empty string (""), a default name will be specified when added to the columns collection.</param>
  /// <param name="dataType">A supported `System.Data.DataColumn.DataType`.</param>
  /// <param name="expr">The expression used to create this column. For more information, see the `System.Data.DataColumn.Expression` property.</param>
  /// <exception cref="T:System.ArgumentNullException">No `dataType` was specified.</exception>
  public DataColumn(string columnName, Type dataType, string expr);

  /// <summary>Initializes a new instance of the `System.Data.DataColumn` class using the specified name, data type, expression, and value that determines whether the column is an attribute.</summary>
  /// <param name="columnName">A string that represents the name of the column to be created. If set to `null` or an empty string (""), a default name will be specified when added to the columns collection.</param>
  /// <param name="dataType">A supported `System.Data.DataColumn.DataType`.</param>
  /// <param name="expr">The expression used to create this column. For more information, see the `System.Data.DataColumn.Expression` property.</param>
  /// <param name="type">One of the `System.Data.MappingType` values.</param>
  /// <exception cref="T:System.ArgumentNullException">No `dataType` was specified.</exception>
  public DataColumn(string columnName, Type dataType, string expr, MappingType type);

  /// <summary>Changes the ordinal or position of the `System.Data.DataColumn` to the specified ordinal or position.</summary>
  /// <param name="ordinal">The specified ordinal.</param>
  public void SetOrdinal(int ordinal);

  /// <summary>Gets the `System.Data.DataColumn.Expression` of the column, if one exists.</summary>
  /// <returns>The `System.Data.DataColumn.Expression` value, if the property is set; otherwise, the `System.Data.DataColumn.ColumnName` property.</returns>
  public string ToString();
}
