using System.Data;

/// <summary>Represents an SQL statement that is executed while connected to a data source, and is implemented by .NET data providers that access relational databases.</summary>
public interface IDbCommand {

  /// <summary>Gets or sets the text command to run against the data source.</summary>
  /// <returns>The text command to execute. The default value is an empty string ("").</returns>
  public string CommandText { get; set; }

  /// <summary>Gets or sets the wait time (in seconds) before terminating the attempt to execute a command and generating an error.</summary>
  /// <exception cref="T:System.ArgumentException">The property value assigned is less than 0.</exception>
  /// <returns>The time (in seconds) to wait for the command to execute. The default value is 30 seconds.</returns>
  public int CommandTimeout { get; set; }

  /// <summary>Indicates or specifies how the `System.Data.IDbCommand.CommandText` property is interpreted.</summary>
  /// <returns>One of the `System.Data.CommandType` values. The default is `Text`.</returns>
  public CommandType CommandType { get; set; }

  /// <summary>Gets or sets the `System.Data.IDbConnection` used by this instance of the `System.Data.IDbCommand`.</summary>
  /// <returns>The connection to the data source.</returns>
  public IDbConnection Connection { get; set; }

  /// <summary>Gets the `System.Data.IDataParameterCollection`.</summary>
  /// <returns>The parameters of the SQL statement or stored procedure.</returns>
  public IDataParameterCollection Parameters { get; }

  /// <summary>Gets or sets the transaction within which the `Command` object of a .NET data provider executes.</summary>
  /// <returns>the `Command` object of a .NET Framework data provider executes. The default value is `null`.</returns>
  public IDbTransaction Transaction { get; set; }

  /// <summary>Gets or sets how command results are applied to the `System.Data.DataRow` when used by the `System.Data.IDataAdapter.Update(System.Data.DataSet)` method of a `System.Data.Common.DbDataAdapter`.</summary>
  /// <exception cref="T:System.ArgumentException">The value entered was not one of the `System.Data.UpdateRowSource` values.</exception>
  /// <returns>One of the `System.Data.UpdateRowSource` values. The default is `Both` unless the command is automatically generated. Then the default is `None`.</returns>
  public UpdateRowSource UpdatedRowSource { get; set; }

  /// <summary>Attempts to cancels the execution of an `System.Data.IDbCommand`.</summary>
  public void Cancel();

  /// <summary>Creates a new instance of an `System.Data.IDbDataParameter` object.</summary>
  /// <returns>An `IDbDataParameter` object.</returns>
  public IDbDataParameter CreateParameter();

  /// <summary>Executes an SQL statement against the `Connection` object of a .NET data provider, and returns the number of rows affected.</summary>
  /// <exception cref="T:System.InvalidOperationException">The connection does not exist. -or- The connection is not open.</exception>
  /// <returns>The number of rows affected.</returns>
  public int ExecuteNonQuery();

  /// <summary>Executes the `System.Data.IDbCommand.CommandText` against the `System.Data.IDbCommand.Connection` and builds an `System.Data.IDataReader`.</summary>
  /// <returns>An `System.Data.IDataReader` object.</returns>
  public IDataReader ExecuteReader();

  /// <summary>Executes the `System.Data.IDbCommand.CommandText` against the `System.Data.IDbCommand.Connection`, and builds an `System.Data.IDataReader` using one of the `System.Data.CommandBehavior` values.</summary>
  /// <param name="behavior">One of the `System.Data.CommandBehavior` values.</param>
  /// <returns>An `System.Data.IDataReader` object.</returns>
  public IDataReader ExecuteReader(CommandBehavior behavior);

  /// <summary>Executes the query, and returns the first column of the first row in the resultset returned by the query. Extra columns or rows are ignored.</summary>
  /// <returns>The first column of the first row in the resultset.</returns>
  public object ExecuteScalar();

  /// <summary>Creates a prepared (or compiled) version of the command on the data source.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Data.OleDb.OleDbCommand.Connection` is not set. -or- The `System.Data.OleDb.OleDbCommand.Connection` is not `System.Data.OleDb.OleDbConnection.Open`.</exception>
  public void Prepare();
}
