using System.Data;

/// <summary>Specifies how a command string is interpreted.</summary>
public enum CommandType {

  /// <summary>An SQL text command. (Default.)</summary>
  Text,

  /// <summary>The name of a stored procedure.</summary>
  StoredProcedure,

  /// <summary>The name of a table.</summary>
  TableDirect,
}
