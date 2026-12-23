using System.Diagnostics;

/// <summary>Specifies the priority level of a thread.</summary>
public enum ThreadPriorityLevel {

  /// <summary>Specifies idle priority. This is the lowest possible priority value of all threads, independent of the value of the associated `System.Diagnostics.ProcessPriorityClass`.</summary>
  Idle,

  /// <summary>Specifies lowest priority. This is two steps below the normal priority for the associated `System.Diagnostics.ProcessPriorityClass`.</summary>
  Lowest,

  /// <summary>Specifies one step below the normal priority for the associated `System.Diagnostics.ProcessPriorityClass`.</summary>
  BelowNormal,

  /// <summary>Specifies normal priority for the associated `System.Diagnostics.ProcessPriorityClass`.</summary>
  Normal,

  /// <summary>Specifies one step above the normal priority for the associated `System.Diagnostics.ProcessPriorityClass`.</summary>
  AboveNormal,

  /// <summary>Specifies highest priority. This is two steps above the normal priority for the associated `System.Diagnostics.ProcessPriorityClass`.</summary>
  Highest,

  /// <summary>Specifies time-critical priority. This is the highest priority of all threads, independent of the value of the associated `System.Diagnostics.ProcessPriorityClass`.</summary>
  TimeCritical,
}
