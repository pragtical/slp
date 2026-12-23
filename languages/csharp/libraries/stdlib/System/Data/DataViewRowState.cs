using System.Data;

/// <summary>Describes the version of data in a `System.Data.DataRow`.</summary>
public enum DataViewRowState {

  /// <summary>None.</summary>
  None,

  /// <summary>An unchanged row.</summary>
  Unchanged,

  /// <summary>A new row.</summary>
  Added,

  /// <summary>A deleted row.</summary>
  Deleted,

  /// <summary>A current version of original data that has been modified (see `ModifiedOriginal`).</summary>
  ModifiedCurrent,

  /// <summary>Current rows including unchanged, new, and modified rows. By default, `System.Data.DataViewRowState` is set to CurrentRows.</summary>
  CurrentRows,

  /// <summary>The original version of the data that was modified. (Although the data has since been modified, it is available as `ModifiedCurrent`).</summary>
  ModifiedOriginal,

  /// <summary>Original rows including unchanged and deleted rows.</summary>
  OriginalRows,
}
