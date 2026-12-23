using System.Threading;

/// <summary>Represents a thread synchronization event that, when signaled, must be reset manually. This class is a lightweight alternative to `System.Threading.ManualResetEvent`.</summary>
public class ManualResetEventSlim {

  /// <summary>Gets whether the event is set.</summary>
  /// <returns>true if the event is set; otherwise, false.</returns>
  public bool IsSet { get; }

  /// <summary>Gets the number of spin waits that will occur before falling back to a kernel-based wait operation.</summary>
  /// <returns>Returns the number of spin waits that will occur before falling back to a kernel-based wait operation.</returns>
  public int SpinCount { get; }

  /// <summary>Gets the underlying `System.Threading.WaitHandle` object for this `System.Threading.ManualResetEventSlim`.</summary>
  /// <returns>The underlying `System.Threading.WaitHandle` event object for this `System.Threading.ManualResetEventSlim`.</returns>
  public WaitHandle WaitHandle { get; }

  /// <summary>Initializes a new instance of the `System.Threading.ManualResetEventSlim` class with an initial state of nonsignaled.</summary>
  public ManualResetEventSlim();

  /// <summary>Initializes a new instance of the `System.Threading.ManualResetEventSlim` class with a Boolean value indicating whether to set the initial state to signaled.</summary>
  /// <param name="initialState">true to set the initial state signaled; false to set the initial state to nonsignaled.</param>
  public ManualResetEventSlim(bool initialState);

  /// <summary>Initializes a new instance of the `System.Threading.ManualResetEventSlim` class with a Boolean value indicating whether to set the initial state to signaled and a specified spin count.</summary>
  /// <param name="initialState">true to set the initial state to signaled; false to set the initial state to nonsignaled.</param>
  /// <param name="spinCount">The number of spin waits that will occur before falling back to a kernel-based wait operation.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`spinCount` is less than 0 or greater than the maximum allowed value.</exception>
  public ManualResetEventSlim(bool initialState, int spinCount);

  /// <summary>Releases all resources used by the current instance of the `System.Threading.ManualResetEventSlim` class.</summary>
  public void Dispose();

  /// <summary>Sets the state of the event to nonsignaled, which causes threads to block.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void Reset();

  /// <summary>Sets the state of the event to signaled, which allows one or more threads waiting on the event to proceed.</summary>
  public void Set();

  /// <summary>Blocks the current thread until the current `System.Threading.ManualResetEventSlim` is set.</summary>
  /// <exception cref="T:System.InvalidOperationException">The maximum number of waiters has been exceeded.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  public void Wait();

  /// <summary>Blocks the current thread until the current `System.Threading.ManualResetEventSlim` is set, using a 32-bit signed integer to measure the time interval.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite`(-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.InvalidOperationException">The maximum number of waiters has been exceeded.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>`true` if the `System.Threading.ManualResetEventSlim` was set; otherwise, `false`.</returns>
  public bool Wait(int millisecondsTimeout);

  /// <summary>Blocks the current thread until the current `System.Threading.ManualResetEventSlim` is set, using a 32-bit signed integer to measure the time interval, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite`(-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.InvalidOperationException">The maximum number of waiters has been exceeded.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed or the `System.Threading.CancellationTokenSource` that created `cancellationToken` has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  /// <returns>`true` if the `System.Threading.ManualResetEventSlim` was set; otherwise, `false`.</returns>
  public bool Wait(int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Blocks the current thread until the current `System.Threading.ManualResetEventSlim` receives a signal, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.InvalidOperationException">The maximum number of waiters has been exceeded.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed or the `System.Threading.CancellationTokenSource` that created `cancellationToken` has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  public void Wait(CancellationToken cancellationToken);

  /// <summary>Blocks the current thread until the current `System.Threading.ManualResetEventSlim` is set, using a `System.TimeSpan` to measure the time interval.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- The number of milliseconds in `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The maximum number of waiters has been exceeded.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>`true` if the `System.Threading.ManualResetEventSlim` was set; otherwise, `false`.</returns>
  public bool Wait(TimeSpan timeout);

  /// <summary>Blocks the current thread until the current `System.Threading.ManualResetEventSlim` is set, using a `System.TimeSpan` to measure the time interval, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- The number of milliseconds in `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The maximum number of waiters has been exceeded.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed or the `System.Threading.CancellationTokenSource` that created `cancellationToken` has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  /// <returns>`true` if the `System.Threading.ManualResetEventSlim` was set; otherwise, `false`.</returns>
  public bool Wait(TimeSpan timeout, CancellationToken cancellationToken);
}
