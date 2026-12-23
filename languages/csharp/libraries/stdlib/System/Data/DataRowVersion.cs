using System.Data;

/// <summary>Describes the version of a `System.Data.DataRow`.</summary>
public enum DataRowVersion {

  /// <summary>The row contains its original values.</summary>
  Original,

  /// <summary>The row contains current values.</summary>
  Current,

  /// <summary>The row contains a proposed value.</summary>
  Proposed,

  /// <summary>The default version of `System.Data.DataRowState`. For a `DataRowState` value of `Added`, `Modified` or `Deleted`, the default version is `Current`. For a `System.Data.DataRowState` value of `Detached`, the version is `Proposed`.</summary>
  Default,
}
