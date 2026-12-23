using System.Data.Common;

/// <summary>The base class for all exceptions thrown on behalf of the data source.</summary>
public class DbException : ExternalException {

  /// <summary>Indicates whether the error represented by this `System.Data.Common.DbException` could be a transient error, i.e. if retrying the triggering operation may succeed without any other change.</summary>
  /// <returns>`true` if the error represented could be a transient error; `false` otherwise.</returns>
  public bool IsTransient { get; }

  /// <summary>For database providers that support it, contains a standard SQL 5-character return code indicating the success or failure of the database operation. The first 2 characters represent the `class` of the return code (e.g. error, success), while the last 3 characters represent the `subclass`, allowing detection of error scenarios in a database-portable way. For database providers that don't support it, or for inapplicable error scenarios, contains `null`.</summary>
  /// <returns>A standard SQL 5-character return code, or `null`.</returns>
  public string SqlState { get; }

  /// <summary>If this `System.Data.Common.DbException` was thrown when executing a `System.Data.Common.DbBatch`, references the specific `System.Data.Common.DbBatchCommand` that triggered the exception.</summary>
  /// <returns>The specific `System.Data.Common.DbBatchCommand` that triggered the exception.</returns>
  public DbBatchCommand BatchCommand { get; }
}
