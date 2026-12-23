using System.Threading.Tasks;

/// <summary>Enables iterations of parallel loops to interact with other iterations. An instance of this class is provided by the `System.Threading.Tasks.Parallel` class to each loop; you can not create instances in your code.</summary>
public class ParallelLoopState {

  /// <summary>Gets whether any iteration of the loop has thrown an exception that went unhandled by that iteration.</summary>
  /// <returns>`true` if an unhandled exception was thrown; otherwise, `false`.</returns>
  public bool IsExceptional { get; }

  /// <summary>Gets whether any iteration of the loop has called the `System.Threading.Tasks.ParallelLoopState.Stop` method.</summary>
  /// <returns>`true` if any iteration has stopped the loop by calling the `System.Threading.Tasks.ParallelLoopState.Stop` method; otherwise, `false`.</returns>
  public bool IsStopped { get; }

  /// <summary>Gets the lowest iteration of the loop from which `System.Threading.Tasks.ParallelLoopState.Break` was called.</summary>
  /// <returns>The lowest iteration from which `System.Threading.Tasks.ParallelLoopState.Break` was called. In the case of a `System.Threading.Tasks.Parallel.ForEach(System.Collections.Concurrent.Partitioner{},System.Action{})` loop, the value is based on an internally-generated index.</returns>
  public Nullable<long> LowestBreakIteration { get; }

  /// <summary>Gets whether the current iteration of the loop should exit based on requests made by this or other iterations.</summary>
  /// <returns>`true` if the current iteration should exit; otherwise, `false`.</returns>
  public bool ShouldExitCurrentIteration { get; }

  /// <summary>Communicates that the `System.Threading.Tasks.Parallel` loop should cease execution of iterations beyond the current iteration at the system's earliest convenience.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Threading.Tasks.ParallelLoopState.Stop` method was previously called. `System.Threading.Tasks.ParallelLoopState.Break` and `System.Threading.Tasks.ParallelLoopState.Stop` may not be used in combination by iterations of the same loop.</exception>
  public void Break();

  /// <summary>Communicates that the `System.Threading.Tasks.Parallel` loop should cease execution at the system's earliest convenience.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Threading.Tasks.ParallelLoopState.Break` method was called previously. `System.Threading.Tasks.ParallelLoopState.Break` and `System.Threading.Tasks.ParallelLoopState.Stop` may not be used in combination by iterations of the same loop.</exception>
  public void Stop();
}
