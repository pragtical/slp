using System.Data;

/// <summary>Provides a means of reading one or more forward-only streams of result sets obtained by executing a command at a data source, and is implemented by .NET data providers that access relational databases.</summary>
public interface IDataReader {

  /// <summary>Gets a value indicating the depth of nesting for the current row.</summary>
  /// <returns>The level of nesting.</returns>
  public int Depth { get; }

  /// <summary>Gets a value indicating whether the data reader is closed.</summary>
  /// <returns>`true` if the data reader is closed; otherwise, `false`.</returns>
  public bool IsClosed { get; }

  /// <summary>Gets the number of rows changed, inserted, or deleted by execution of the SQL statement.</summary>
  /// <returns>The number of rows changed, inserted, or deleted; 0 if no rows were affected or the statement failed; and -1 for SELECT statements.</returns>
  public int RecordsAffected { get; }

  /// <summary>Closes the `System.Data.IDataReader` Object.</summary>
  public void Close();

  /// <summary>Returns a `System.Data.DataTable` that describes the column metadata of the `System.Data.IDataReader`. Returns `null` if the executed command returned no resultset, or after `System.Data.IDataReader.NextResult` returns `false`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Data.IDataReader` is closed.</exception>
  /// <returns>A `System.Data.DataTable` that describes the column metadata.</returns>
  public DataTable GetSchemaTable();

  /// <summary>Advances the data reader to the next result, when reading the results of batch SQL statements.</summary>
  /// <returns>`true` if there are more rows; otherwise, `false`.</returns>
  public bool NextResult();

  /// <summary>Advances the `System.Data.IDataReader` to the next record.</summary>
  /// <returns>`true` if there are more rows; otherwise, `false`.</returns>
  public bool Read();
}
