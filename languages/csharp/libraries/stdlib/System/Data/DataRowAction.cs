using System.Data;

/// <summary>Describes an action performed on a `System.Data.DataRow`.</summary>
public enum DataRowAction {

  /// <summary>The row has not changed.</summary>
  Nothing,

  /// <summary>The row was deleted from the table.</summary>
  Delete,

  /// <summary>The row has changed.</summary>
  Change,

  /// <summary>The most recent change to the row has been rolled back.</summary>
  Rollback,

  /// <summary>The changes to the row have been committed.</summary>
  Commit,

  /// <summary>The row has been added to the table.</summary>
  Add,

  /// <summary>The original version of the row has been changed.</summary>
  ChangeOriginal,

  /// <summary>The original and the current versions of the row have been changed.</summary>
  ChangeCurrentAndOriginal,
}
