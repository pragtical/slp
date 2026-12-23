using System.Threading.Tasks;

/// <summary>Options to control behavior when awaiting.</summary>
public enum ConfigureAwaitOptions {

  /// <summary>No options specified.</summary>
  None,

  /// <summary>Attempts to marshal the continuation back to the original `System.Threading.SynchronizationContext` or `System.Threading.Tasks.TaskScheduler` present on the originating thread at the time of the await.</summary>
  ContinueOnCapturedContext,

  /// <summary>Avoids throwing an exception at the completion of awaiting a `System.Threading.Tasks.Task` that ends in the `System.Threading.Tasks.TaskStatus.Faulted` or `System.Threading.Tasks.TaskStatus.Canceled` state.</summary>
  SuppressThrowing,

  /// <summary>Forces an await on an already completed `System.Threading.Tasks.Task` to behave as if the `System.Threading.Tasks.Task` wasn't yet completed, such that the current asynchronous method will be forced to yield its execution.</summary>
  ForceYielding,
}
