using System.Diagnostics;

/// <summary>Provides trace event data specific to a thread and a process.</summary>
public class TraceEventCache {

  /// <summary>Gets the call stack for the current thread.</summary>
  /// <returns>A string containing stack trace information. This value can be an empty string ("").</returns>
  public string Callstack { get; }

  /// <summary>Gets the date and time at which the event trace occurred.</summary>
  /// <returns>A `System.DateTime` structure whose value is a date and time expressed in Coordinated Universal Time (UTC).</returns>
  public DateTime DateTime { get; }

  /// <summary>Gets the correlation data, contained in a stack.</summary>
  /// <returns>A `System.Collections.Stack` containing correlation data.</returns>
  public Stack LogicalOperationStack { get; }

  /// <summary>Gets the unique identifier of the current process.</summary>
  /// <returns>The system-generated unique identifier of the current process.</returns>
  public int ProcessId { get; }

  /// <summary>Gets a unique identifier for the current managed thread.</summary>
  /// <returns>A string that represents a unique integer identifier for this managed thread.</returns>
  public string ThreadId { get; }

  /// <summary>Gets the current number of ticks in the timer mechanism.</summary>
  /// <returns>The tick counter value of the underlying timer mechanism.</returns>
  public long Timestamp { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.TraceEventCache` class.</summary>
  public TraceEventCache();
}
