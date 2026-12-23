using System.Data.Common;

/// <summary>Represents a single command within a `System.Data.Common.DbBatch`. A batch can be executed against a data source in a single round trip.</summary>
public class DbBatchCommand {

  /// <summary>Gets or sets the text command to run against the data source.</summary>
  /// <returns>The text command to execute. The default value is an empty string ("").</returns>
  public string CommandText { get; set; }

  /// <summary>Gets or sets how the `System.Data.Common.DbBatchCommand.CommandText` property is interpreted.</summary>
  /// <returns>One of the enumeration values that specifies how a command string is interpreted. The default is `Text`.</returns>
  public CommandType CommandType { get; set; }

  /// <summary>Gets the number of rows changed, inserted, or deleted by execution of this specific `System.Data.Common.DbBatchCommand`.</summary>
  /// <returns>The number of rows changed, inserted, or deleted. -1 for SELECT statements; 0 if no rows were affected or the statement failed.</returns>
  public int RecordsAffected { get; }

  /// <summary>Gets the collection of `System.Data.Common.DbParameter` objects. For more information on parameters, see Configuring Parameters and Parameter Data Types.</summary>
  /// <returns>The parameters of the SQL statement or stored procedure.</returns>
  public DbParameterCollection Parameters { get; }

  /// <summary>Access the `bool` property `DbBatchCommand.CanCreateParameter`.</summary>
  public bool CanCreateParameter { get; }

  /// <summary>Call `CreateParameter()` to obtain a `DbParameter` value.</summary>
  public DbParameter CreateParameter();
}
