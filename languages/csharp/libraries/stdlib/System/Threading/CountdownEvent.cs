using System.Threading;

/// <summary>Represents a synchronization primitive that is signaled when its count reaches zero.</summary>
public class CountdownEvent {

  /// <summary>Gets the number of remaining signals required to set the event.</summary>
  /// <returns>The number of remaining signals required to set the event.</returns>
  public int CurrentCount { get; }

  /// <summary>Gets the numbers of signals initially required to set the event.</summary>
  /// <returns>The number of signals initially required to set the event.</returns>
  public int InitialCount { get; }

  /// <summary>Indicates whether the `System.Threading.CountdownEvent` object's current count has reached zero.</summary>
  /// <returns>`true` if the current count is zero; otherwise, `false`.</returns>
  public bool IsSet { get; }

  /// <summary>Gets a `System.Threading.WaitHandle` that is used to wait for the event to be set.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <returns>A `System.Threading.WaitHandle` that is used to wait for the event to be set.</returns>
  public WaitHandle WaitHandle { get; }

  /// <summary>Initializes a new instance of `System.Threading.CountdownEvent` class with the specified count.</summary>
  /// <param name="initialCount">The number of signals initially required to set the `System.Threading.CountdownEvent`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`initialCount` is less than 0.</exception>
  public CountdownEvent(int initialCount);

  /// <summary>Increments the `System.Threading.CountdownEvent`'s current count by one.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is already set. -or- `System.Threading.CountdownEvent.CurrentCount` is equal to or greater than `System.Int32.MaxValue`.</exception>
  public void AddCount();

  /// <summary>Increments the `System.Threading.CountdownEvent`'s current count by a specified value.</summary>
  /// <param name="signalCount">The value by which to increase `System.Threading.CountdownEvent.CurrentCount`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signalCount` is less than or equal to 0.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is already set. -or- `System.Threading.CountdownEvent.CurrentCount` is equal to or greater than `System.Int32.MaxValue` after count is incremented by `signalCount`.</exception>
  public void AddCount(int signalCount);

  /// <summary>Releases all resources used by the current instance of the `System.Threading.CountdownEvent` class.</summary>
  public void Dispose();

  /// <summary>Resets the `System.Threading.CountdownEvent.CurrentCount` to the value of `System.Threading.CountdownEvent.InitialCount`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  public void Reset();

  /// <summary>Resets the `System.Threading.CountdownEvent.InitialCount` property to a specified value.</summary>
  /// <param name="count">The number of signals required to set the `System.Threading.CountdownEvent`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than 0.</exception>
  public void Reset(int count);

  /// <summary>Registers a signal with the `System.Threading.CountdownEvent`, decrementing the value of `System.Threading.CountdownEvent.CurrentCount`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is already set.</exception>
  /// <returns>`true` if the signal caused the count to reach zero and the event was set; otherwise, `false`.</returns>
  public bool Signal();

  /// <summary>Registers multiple signals with the `System.Threading.CountdownEvent`, decrementing the value of `System.Threading.CountdownEvent.CurrentCount` by the specified amount.</summary>
  /// <param name="signalCount">The number of signals to register.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signalCount` is less than 1.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is already set. -or- Or `signalCount` is greater than `System.Threading.CountdownEvent.CurrentCount`.</exception>
  /// <returns>`true` if the signals caused the count to reach zero and the event was set; otherwise, `false`.</returns>
  public bool Signal(int signalCount);

  /// <summary>Attempts to increment `System.Threading.CountdownEvent.CurrentCount` by one.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Threading.CountdownEvent.CurrentCount` is equal to `System.Int32.MaxValue`.</exception>
  /// <returns>`true` if the increment succeeded; otherwise, false. If `System.Threading.CountdownEvent.CurrentCount` is already at zero, this method will return `false`.</returns>
  public bool TryAddCount();

  /// <summary>Attempts to increment `System.Threading.CountdownEvent.CurrentCount` by a specified value.</summary>
  /// <param name="signalCount">The value by which to increase `System.Threading.CountdownEvent.CurrentCount`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`signalCount` is less than or equal to 0.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Threading.CountdownEvent.CurrentCount` + `signalCount` is equal to or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>`true` if the increment succeeded; otherwise, false. If `System.Threading.CountdownEvent.CurrentCount` is already at zero this will return `false`.</returns>
  public bool TryAddCount(int signalCount);

  /// <summary>Blocks the current thread until the `System.Threading.CountdownEvent` is set.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  public void Wait();

  /// <summary>Blocks the current thread until the `System.Threading.CountdownEvent` is set, using a 32-bit signed integer to measure the timeout.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite`(-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <returns>`true` if the `System.Threading.CountdownEvent` was set; otherwise, `false`.</returns>
  public bool Wait(int millisecondsTimeout);

  /// <summary>Blocks the current thread until the `System.Threading.CountdownEvent` is set, using a 32-bit signed integer to measure the timeout, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite`(-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <returns>`true` if the `System.Threading.CountdownEvent` was set; otherwise, `false`.</returns>
  public bool Wait(int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Blocks the current thread until the `System.Threading.CountdownEvent` is set, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  public void Wait(CancellationToken cancellationToken);

  /// <summary>Blocks the current thread until the `System.Threading.CountdownEvent` is set, using a `System.TimeSpan` to measure the timeout.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out -or- timeout is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>`true` if the `System.Threading.CountdownEvent` was set; otherwise, `false`.</returns>
  public bool Wait(TimeSpan timeout);

  /// <summary>Blocks the current thread until the `System.Threading.CountdownEvent` is set, using a `System.TimeSpan` to measure the timeout, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out -or- timeout is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>`true` if the `System.Threading.CountdownEvent` was set; otherwise, `false`.</returns>
  public bool Wait(TimeSpan timeout, CancellationToken cancellationToken);
}
