using System.Diagnostics;

/// <summary>Indicates the priority that the system associates with a process. This value, together with the priority value of each thread of the process, determines each thread's base priority level.</summary>
public enum ProcessPriorityClass {

  /// <summary>Specifies that the process has no special scheduling needs.</summary>
  Normal,

  /// <summary>Specifies that the threads of this process run only when the system is idle, such as a screen saver. The threads of the process are preempted by the threads of any process running in a higher priority class. This priority class is inherited by child processes.</summary>
  Idle,

  /// <summary>Specifies that the process performs time-critical tasks that must be executed immediately, such as the `Task List` dialog, which must respond quickly when called by the user, regardless of the load on the operating system. The threads of the process preempt the threads of normal or idle priority class processes. ``Use extreme care when specifying `High` for the process's priority class, because a high priority class application can use nearly all available processor time.</summary>
  High,

  /// <summary>Specifies that the process has the highest possible priority. ``The threads of a process with `RealTime` priority preempt the threads of all other processes, including operating system processes performing important tasks. Thus, a `RealTime` priority process that executes for more than a very brief interval can cause disk caches not to flush or cause the mouse to be unresponsive.</summary>
  RealTime,

  /// <summary>Specifies that the process has priority above `Idle` but below `Normal`.</summary>
  BelowNormal,

  /// <summary>Specifies that the process has priority higher than `Normal` but lower than `High`.</summary>
  AboveNormal,
}
