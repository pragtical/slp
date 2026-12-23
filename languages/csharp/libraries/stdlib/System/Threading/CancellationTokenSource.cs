using System.Threading;

/// <summary>Signals to a `System.Threading.CancellationToken` that it should be canceled.</summary>
public class CancellationTokenSource {

  /// <summary>Gets whether cancellation has been requested for this `System.Threading.CancellationTokenSource`.</summary>
  /// <returns>`true` if cancellation has been requested for this `System.Threading.CancellationTokenSource`; otherwise, `false`.</returns>
  public bool IsCancellationRequested { get; }

  /// <summary>Gets the `System.Threading.CancellationToken` associated with this `System.Threading.CancellationTokenSource`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The token source has been disposed.</exception>
  /// <returns>The `System.Threading.CancellationToken` associated with this `System.Threading.CancellationTokenSource`.</returns>
  public CancellationToken Token { get; }

  /// <summary>Initializes a new instance of the `System.Threading.CancellationTokenSource` class.</summary>
  public CancellationTokenSource();

  /// <summary>Initializes a new instance of the `System.Threading.CancellationTokenSource` class that will be canceled after the specified delay in milliseconds.</summary>
  /// <param name="millisecondsDelay">The time interval in milliseconds to wait before canceling this `System.Threading.CancellationTokenSource`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsDelay` is less than -1.</exception>
  public CancellationTokenSource(int millisecondsDelay);

  /// <summary>Initializes a new instance of the `System.Threading.CancellationTokenSource` class that will be canceled after the specified time span.</summary>
  /// <param name="delay">The time interval to wait before canceling this `System.Threading.CancellationTokenSource`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`delay`.`System.TimeSpan.TotalMilliseconds` is less than -1 or greater than `System.Int32.MaxValue` (or `System.UInt32.MaxValue` - 1 on some versions of .NET). Note that this upper bound is more restrictive than `System.TimeSpan.MaxValue`.</exception>
  public CancellationTokenSource(TimeSpan delay);

  /// <summary>Initializes a new instance of the `System.Threading.CancellationTokenSource` class that will be canceled after the specified `System.TimeSpan`.</summary>
  /// <param name="delay">The time interval to wait before canceling this `System.Threading.CancellationTokenSource`.</param>
  /// <param name="timeProvider">The `System.TimeProvider` with which to interpret the `delay`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`delay`'s `System.TimeSpan.TotalMilliseconds` is less than -1 or greater than `System.UInt32.MaxValue` - 1.</exception>
  /// <exception cref="T:System.ArgumentNullException">`timeProvider` is `null`.</exception>
  public CancellationTokenSource(TimeSpan delay, TimeProvider timeProvider);

  /// <summary>Communicates a request for cancellation.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.AggregateException">An aggregate exception containing all the exceptions thrown by the registered callbacks on the associated `System.Threading.CancellationToken`.</exception>
  public void Cancel();

  /// <summary>Communicates a request for cancellation, and specifies whether remaining callbacks and cancelable operations should be processed if an exception occurs.</summary>
  /// <param name="throwOnFirstException">`true` if exceptions should immediately propagate; otherwise, `false`.</param>
  /// <exception cref="T:System.ObjectDisposedException">This `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.AggregateException">An aggregate exception containing all the exceptions thrown by the registered callbacks on the associated `System.Threading.CancellationToken`.</exception>
  public void Cancel(bool throwOnFirstException);

  /// <summary>Schedules a cancel operation on this `System.Threading.CancellationTokenSource` after the specified number of milliseconds.</summary>
  /// <param name="millisecondsDelay">The time span to wait before canceling this `System.Threading.CancellationTokenSource`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The exception thrown when this `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The exception thrown when `millisecondsDelay` is less than -1.</exception>
  public void CancelAfter(int millisecondsDelay);

  /// <summary>Schedules a cancel operation on this `System.Threading.CancellationTokenSource` after the specified time span.</summary>
  /// <param name="delay">The time span to wait before canceling this `System.Threading.CancellationTokenSource`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The exception thrown when this `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`delay`.`System.TimeSpan.TotalMilliseconds` is less than -1 or greater than Int32.MaxValue (or UInt32.MaxValue - 1 on some versions of .NET). Note that this upper bound is more restrictive than TimeSpan.MaxValue.</exception>
  public void CancelAfter(TimeSpan delay);

  /// <summary>Communicates a request for cancellation asynchronously.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <returns>A task that will complete after cancelable operations and callbacks registered with the associated `System.Threading.CancellationToken` have completed.</returns>
  public Task CancelAsync();

  /// <summary>Creates a `System.Threading.CancellationTokenSource` that will be in the canceled state when the supplied token is in the canceled state.</summary>
  /// <param name="token">The cancellation token to observe.</param>
  /// <returns>An object that's linked to the source token.</returns>
  public static CancellationTokenSource CreateLinkedTokenSource(CancellationToken token);

  /// <summary>Creates a `System.Threading.CancellationTokenSource` that will be in the canceled state when any of the source tokens are in the canceled state.</summary>
  /// <param name="token1">The first cancellation token to observe.</param>
  /// <param name="token2">The second cancellation token to observe.</param>
  /// <exception cref="T:System.ObjectDisposedException">A `System.Threading.CancellationTokenSource` associated with one of the source tokens has been disposed.</exception>
  /// <returns>A `System.Threading.CancellationTokenSource` that is linked to the source tokens.</returns>
  public static CancellationTokenSource CreateLinkedTokenSource(CancellationToken token1, CancellationToken token2);

  /// <summary>Creates a `System.Threading.CancellationTokenSource` that will be in the canceled state when any of the source tokens are in the canceled state.</summary>
  /// <param name="tokens">The `System.Threading.CancellationToken` instances to observe.</param>
  /// <returns>A `System.Threading.CancellationTokenSource` that is linked to the source tokens.</returns>
  public static CancellationTokenSource CreateLinkedTokenSource(ReadOnlySpan<CancellationToken> tokens);

  /// <summary>Creates a `System.Threading.CancellationTokenSource` that will be in the canceled state when any of the source tokens in the specified array are in the canceled state.</summary>
  /// <param name="tokens">An array that contains the cancellation token instances to observe.</param>
  /// <exception cref="T:System.ObjectDisposedException">A `System.Threading.CancellationTokenSource` associated with one of the source tokens has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`tokens` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`tokens` is empty.</exception>
  /// <returns>A `System.Threading.CancellationTokenSource` that is linked to the source tokens.</returns>
  public static CancellationTokenSource CreateLinkedTokenSource(params CancellationToken[] tokens);

  /// <summary>Releases all resources used by the current instance of the `System.Threading.CancellationTokenSource` class.</summary>
  public void Dispose();

  /// <summary>Attempts to reset the `System.Threading.CancellationTokenSource` to be used for an unrelated operation.</summary>
  /// <returns>`true` if the `System.Threading.CancellationTokenSource` has not had cancellation requested and could have its state reset to be reused for a subsequent operation; otherwise, `false`.</returns>
  public bool TryReset();
}
