using System.Threading.Tasks.Sources;

/// <summary>Indicates the status of an `System.Threading.Tasks.Sources.IValueTaskSource` or `System.Threading.Tasks.Sources.IValueTaskSource`.</summary>
public enum ValueTaskSourceStatus {

  /// <summary>The operation has not yet completed.</summary>
  Pending,

  /// <summary>The operation completed successfully.</summary>
  Succeeded,

  /// <summary>The operation completed with an error.</summary>
  Faulted,

  /// <summary>The operation completed due to cancellation.</summary>
  Canceled,
}
