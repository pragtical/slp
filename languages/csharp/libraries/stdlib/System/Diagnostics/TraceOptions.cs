using System.Diagnostics;

/// <summary>Specifies trace data options to be written to the trace output.</summary>
public enum TraceOptions {

  /// <summary>Do not write any elements.</summary>
  None,

  /// <summary>Write the logical operation stack, which is represented by the return value of the `System.Diagnostics.CorrelationManager.LogicalOperationStack` property.</summary>
  LogicalOperationStack,

  /// <summary>Write the date and time.</summary>
  DateTime,

  /// <summary>Write the timestamp, which is represented by the return value of the `System.Diagnostics.Stopwatch.GetTimestamp` method.</summary>
  Timestamp,

  /// <summary>Write the process identity, which is represented by the return value of the `System.Diagnostics.Process.Id` property.</summary>
  ProcessId,

  /// <summary>Write the thread identity, which is represented by the return value of the `System.Threading.Thread.ManagedThreadId` property for the current thread.</summary>
  ThreadId,

  /// <summary>Write the call stack, which is represented by the return value of the `System.Environment.StackTrace` property.</summary>
  Callstack,
}
