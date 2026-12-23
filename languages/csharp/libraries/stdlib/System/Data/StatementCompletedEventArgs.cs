using System.Data;

/// <summary>Provides additional information for the `System.Data.SqlClient.SqlCommand.StatementCompleted` event.</summary>
public class StatementCompletedEventArgs : EventArgs {

  /// <summary>Indicates the number of rows affected by the statement that caused the `System.Data.SqlClient.SqlCommand.StatementCompleted` event to occur.</summary>
  /// <returns>The number of rows affected.</returns>
  public int RecordCount { get; }

  /// <summary>Creates a new instance of the `System.Data.StatementCompletedEventArgs` class.</summary>
  /// <param name="recordCount">Indicates the number of rows affected by the statement that caused the `System.Data.SqlClient.SqlCommand.StatementCompleted` event to occur.</param>
  public StatementCompletedEventArgs(int recordCount);
}
