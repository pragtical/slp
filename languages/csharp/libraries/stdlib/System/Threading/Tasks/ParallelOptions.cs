using System.Threading.Tasks;

/// <summary>Stores options that configure the operation of methods on the `System.Threading.Tasks.Parallel` class.</summary>
public class ParallelOptions {

  /// <summary>Gets or sets the `System.Threading.CancellationToken` associated with this `System.Threading.Tasks.ParallelOptions` instance.</summary>
  /// <returns>The token that is associated with this instance.</returns>
  public CancellationToken CancellationToken { get; set; }

  /// <summary>Gets or sets the maximum number of concurrent tasks enabled by this `System.Threading.Tasks.ParallelOptions` instance.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to zero or to a value that is less than -1.</exception>
  /// <returns>An integer that represents the maximum degree of parallelism.</returns>
  public int MaxDegreeOfParallelism { get; set; }

  /// <summary>Gets or sets the `System.Threading.Tasks.TaskScheduler` associated with this `System.Threading.Tasks.ParallelOptions` instance. Setting this property to null indicates that the current scheduler should be used.</summary>
  /// <returns>The task scheduler that is associated with this instance.</returns>
  public TaskScheduler TaskScheduler { get; set; }

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.ParallelOptions` class.</summary>
  public ParallelOptions();
}
