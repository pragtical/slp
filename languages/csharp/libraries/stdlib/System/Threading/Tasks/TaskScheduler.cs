using System.Threading.Tasks;

/// <summary>Represents an object that handles the low-level work of queuing tasks onto threads.</summary>
public class TaskScheduler {

  /// <summary>Gets the `System.Threading.Tasks.TaskScheduler` associated with the currently executing task.</summary>
  /// <returns>Returns the `System.Threading.Tasks.TaskScheduler` associated with the currently executing task.</returns>
  public static TaskScheduler Current { get; }

  /// <summary>Gets the default `System.Threading.Tasks.TaskScheduler` instance that is provided by .NET.</summary>
  /// <returns>Returns the default `System.Threading.Tasks.TaskScheduler` instance.</returns>
  public static TaskScheduler Default { get; }

  /// <summary>Gets the unique ID for this `System.Threading.Tasks.TaskScheduler`.</summary>
  /// <returns>Returns the unique ID for this `System.Threading.Tasks.TaskScheduler`.</returns>
  public int Id { get; }

  /// <summary>Indicates the maximum concurrency level this `System.Threading.Tasks.TaskScheduler` is able to support.</summary>
  /// <returns>Returns an integer that represents the maximum concurrency level. The default scheduler returns `System.Int32.MaxValue`.</returns>
  public int MaximumConcurrencyLevel { get; }

  /// <summary>Occurs when a faulted task's unobserved exception is about to trigger exception escalation policy, which, by default, would terminate the process.</summary>
  public static event EventHandler<UnobservedTaskExceptionEventArgs> UnobservedTaskException;

  /// <summary>Creates a `System.Threading.Tasks.TaskScheduler` associated with the current `System.Threading.SynchronizationContext`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current SynchronizationContext may not be used as a TaskScheduler.</exception>
  /// <returns>A `System.Threading.Tasks.TaskScheduler` associated with the current `System.Threading.SynchronizationContext`, as determined by `System.Threading.SynchronizationContext.Current`.</returns>
  public static TaskScheduler FromCurrentSynchronizationContext();
}
