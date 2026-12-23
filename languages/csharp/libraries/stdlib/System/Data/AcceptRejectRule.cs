using System.Data;

/// <summary>Determines the action that occurs when the `System.Data.DataSet.AcceptChanges` or `System.Data.DataTable.RejectChanges` method is invoked on a `System.Data.DataTable` with a `System.Data.ForeignKeyConstraint`.</summary>
public enum AcceptRejectRule {

  /// <summary>No action occurs (default).</summary>
  None,

  /// <summary>Changes are cascaded across the relationship.</summary>
  Cascade,
}
