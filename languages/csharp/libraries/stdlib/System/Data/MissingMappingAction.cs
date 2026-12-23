using System.Data;

/// <summary>Determines the action that occurs when a mapping is missing from a source table or a source column.</summary>
public enum MissingMappingAction {

  /// <summary>The source column or source table is created and added to the `System.Data.DataSet` using its original name.</summary>
  Passthrough,

  /// <summary>The column or table not having a mapping is ignored. Returns `null`.</summary>
  Ignore,

  /// <summary>An `System.InvalidOperationException` is generated if the specified column mapping is missing.</summary>
  Error,
}
