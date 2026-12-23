using System.Threading;

/// <summary>Provides a periodic timer that enables waiting asynchronously for timer ticks.</summary>
public class PeriodicTimer {

  /// <summary>Gets or sets the period between ticks.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` must be `System.Threading.Timeout.InfiniteTimeSpan` or represent a number of milliseconds equal to or larger than 1 and smaller than `System.UInt32.MaxValue`.</exception>
  public TimeSpan Period { get; set; }

  /// <summary>Initializes the timer.</summary>
  /// <param name="period">The time interval in milliseconds between invocations of the callback.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`period` is less than or equal to 0, or greater than or equal to `System.UInt32.MaxValue`.</exception>
  public PeriodicTimer(TimeSpan period);

  /// <summary>Initializes the timer.</summary>
  /// <param name="period">The period between ticks.</param>
  /// <param name="timeProvider">The `System.TimeProvider` used to interpret `period`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`period` must be `System.Threading.Timeout.InfiniteTimeSpan` or represent a number of milliseconds equal to or larger than 1 and smaller than `System.UInt32.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`timeProvider` is `null`.</exception>
  public PeriodicTimer(TimeSpan period, TimeProvider timeProvider);

  /// <summary>Stops the timer and releases the associated managed resources.</summary>
  public void Dispose();

  /// <summary>Waits for the next tick of the timer, or for the timer to be stopped.</summary>
  /// <param name="cancellationToken">A `System.Threading.CancellationToken` for cancelling the asynchronous wait. If cancellation is requested, it affects only the single wait operation; the underlying timer continues firing.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that will be completed due to the timer firing, `System.Threading.PeriodicTimer.Dispose` being called to stop the timer, or cancellation being requested.</returns>
  public ValueTask<bool> WaitForNextTickAsync(CancellationToken cancellationToken = default);
}
