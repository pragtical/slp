using System.IO.Pipelines;

/// <summary>Abstraction for running `System.IO.Pipelines.PipeReader` and `System.IO.Pipelines.PipeWriter` callbacks and continuations.</summary>
public class PipeScheduler {

  /// <summary>The `System.IO.Pipelines.PipeScheduler` implementation that runs callbacks inline.</summary>
  /// <returns>A `System.IO.Pipelines.PipeScheduler` instance that runs callbacks inline.</returns>
  public static PipeScheduler Inline { get; }

  /// <summary>The `System.IO.Pipelines.PipeScheduler` implementation that queues callbacks to the thread pool.</summary>
  /// <returns>A `System.IO.Pipelines.PipeScheduler` instance that queues callbacks to the thread pool.</returns>
  public static PipeScheduler ThreadPool { get; }

  /// <summary>Requests `action` to be run on scheduler with `state` being passed in.</summary>
  /// <param name="action">The single-parameter action delegate to schedule.</param>
  /// <param name="state">The parameter to pass to the `action` delegate.</param>
  public void Schedule(Action<object> action, object state);
}
