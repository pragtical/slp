using System.Threading;

/// <summary>Represents a lightweight alternative to `System.Threading.Semaphore` that limits the number of threads that can access a resource or pool of resources concurrently.</summary>
public class SemaphoreSlim {

  /// <summary>Returns a `System.Threading.WaitHandle` that can be used to wait on the semaphore.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.SemaphoreSlim` has been disposed.</exception>
  /// <returns>A `System.Threading.WaitHandle` that can be used to wait on the semaphore.</returns>
  public WaitHandle AvailableWaitHandle { get; }

  /// <summary>Gets the number of remaining threads that can enter the `System.Threading.SemaphoreSlim` object.</summary>
  /// <returns>The number of remaining threads that can enter the semaphore.</returns>
  public int CurrentCount { get; }

  /// <summary>Initializes a new instance of the `System.Threading.SemaphoreSlim` class, specifying the initial number of requests that can be granted concurrently.</summary>
  /// <param name="initialCount">The initial number of requests for the semaphore that can be granted concurrently.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`initialCount` is less than 0.</exception>
  public SemaphoreSlim(int initialCount);

  /// <summary>Initializes a new instance of the `System.Threading.SemaphoreSlim` class, specifying the initial and maximum number of requests that can be granted concurrently.</summary>
  /// <param name="initialCount">The initial number of requests for the semaphore that can be granted concurrently.</param>
  /// <param name="maxCount">The maximum number of requests for the semaphore that can be granted concurrently.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`initialCount` is less than 0, or `initialCount` is greater than `maxCount`, or `maxCount` is equal to or less than 0.</exception>
  public SemaphoreSlim(int initialCount, int maxCount);

  /// <summary>Releases all resources used by the current instance of the `System.Threading.SemaphoreSlim` class.</summary>
  public void Dispose();

  /// <summary>Releases the `System.Threading.SemaphoreSlim` object once.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.Threading.SemaphoreFullException">The `System.Threading.SemaphoreSlim` has already reached its maximum size.</exception>
  /// <returns>The previous count of the `System.Threading.SemaphoreSlim`.</returns>
  public int Release();

  /// <summary>Releases the `System.Threading.SemaphoreSlim` object a specified number of times.</summary>
  /// <param name="releaseCount">The number of times to exit the semaphore.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`releaseCount` is less than 1.</exception>
  /// <exception cref="T:System.Threading.SemaphoreFullException">The `System.Threading.SemaphoreSlim` has already reached its maximum size.</exception>
  /// <returns>The previous count of the `System.Threading.SemaphoreSlim`.</returns>
  public int Release(int releaseCount);

  /// <summary>Blocks the current thread until it can enter the `System.Threading.SemaphoreSlim`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  public void Wait();

  /// <summary>Blocks the current thread until it can enter the `System.Threading.SemaphoreSlim`, using a 32-bit signed integer that specifies the timeout.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, `System.Threading.Timeout.Infinite` (-1) to wait indefinitely, or zero to test the state of the wait handle and return immediately.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite timeout -or- timeout is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.SemaphoreSlim` has been disposed.</exception>
  /// <returns>`true` if the current thread successfully entered the `System.Threading.SemaphoreSlim`; otherwise, `false`.</returns>
  public bool Wait(int millisecondsTimeout);

  /// <summary>Blocks the current thread until it can enter the `System.Threading.SemaphoreSlim`, using a 32-bit signed integer that specifies the timeout, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, `System.Threading.Timeout.Infinite` (-1) to wait indefinitely, or zero to test the state of the wait handle and return immediately.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite timeout. -or- `millisecondsTimeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.SemaphoreSlim` instance has been disposed, or the `System.Threading.CancellationTokenSource` that created `cancellationToken` has been disposed.</exception>
  /// <returns>`true` if the current thread successfully entered the `System.Threading.SemaphoreSlim`; otherwise, `false`.</returns>
  public bool Wait(int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Blocks the current thread until it can enter the `System.Threading.SemaphoreSlim`, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` token to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  public void Wait(CancellationToken cancellationToken);

  /// <summary>Blocks the current thread until it can enter the `System.Threading.SemaphoreSlim`, using a `System.TimeSpan` to specify the timeout.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely, or a `System.TimeSpan` that represents 0 milliseconds to test the wait handle and return immediately.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1, which represents an infinite timeout. -or- In .NET 9 and earlier versions, `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The semaphoreSlim instance has been disposed.</exception>
  /// <returns>`true` if the current thread successfully entered the `System.Threading.SemaphoreSlim`; otherwise, `false`.</returns>
  public bool Wait(TimeSpan timeout);

  /// <summary>Blocks the current thread until it can enter the `System.Threading.SemaphoreSlim`, using a `System.TimeSpan` that specifies the timeout, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely, or a `System.TimeSpan` that represents 0 milliseconds to test the wait handle and return immediately.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1, which represents an infinite timeout. -or- In .NET 9 and earlier versions, `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The semaphoreSlim instance has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <returns>`true` if the current thread successfully entered the `System.Threading.SemaphoreSlim`; otherwise, `false`.</returns>
  public bool Wait(TimeSpan timeout, CancellationToken cancellationToken);

  /// <summary>Asynchronously waits to enter the `System.Threading.SemaphoreSlim`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.SemaphoreSlim` has been disposed.</exception>
  /// <returns>A task that will complete when the semaphore has been entered.</returns>
  public Task WaitAsync();

  /// <summary>Asynchronously waits to enter the `System.Threading.SemaphoreSlim`, using a 32-bit signed integer to measure the time interval.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, `System.Threading.Timeout.Infinite` (-1) to wait indefinitely, or zero to test the state of the wait handle and return immediately.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite timeout. -or- `millisecondsTimeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A task that will complete with a result of `true` if the current thread successfully entered the `System.Threading.SemaphoreSlim`, otherwise with a result of `false`.</returns>
  public Task<bool> WaitAsync(int millisecondsTimeout);

  /// <summary>Asynchronously waits to enter the `System.Threading.SemaphoreSlim`, using a 32-bit signed integer to measure the time interval, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, `System.Threading.Timeout.Infinite` (-1) to wait indefinitely, or zero to test the state of the wait handle and return immediately.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a number other than -1, which represents an infinite timeout. -or- `millisecondsTimeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  /// <returns>A task that will complete with a result of `true` if the current thread successfully entered the `System.Threading.SemaphoreSlim`, otherwise with a result of `false`.</returns>
  public Task<bool> WaitAsync(int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Asynchronously waits to enter the `System.Threading.SemaphoreSlim`, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` token to observe.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  /// <returns>A task that will complete when the semaphore has been entered.</returns>
  public Task WaitAsync(CancellationToken cancellationToken);

  /// <summary>Asynchronously waits to enter the `System.Threading.SemaphoreSlim`, using a `System.TimeSpan` to measure the time interval.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely, or a `System.TimeSpan` that represents 0 milliseconds to test the wait handle and return immediately.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1, which represents an infinite timeout. -or- In .NET 9 and earlier versions, `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A task that will complete with a result of `true` if the current thread successfully entered the `System.Threading.SemaphoreSlim`, otherwise with a result of `false`.</returns>
  public Task<bool> WaitAsync(TimeSpan timeout);

  /// <summary>Asynchronously waits to enter the `System.Threading.SemaphoreSlim`, using a `System.TimeSpan` to measure the time interval, while observing a `System.Threading.CancellationToken`.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely, or a `System.TimeSpan` that represents 0 milliseconds to test the wait handle and return immediately.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` token to observe.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1, which represents an infinite timeout. -or- In .NET 9 and earlier versions, `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` was canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.SemaphoreSlim` has been disposed.</exception>
  /// <returns>A task that will complete with a result of `true` if the current thread successfully entered the `System.Threading.SemaphoreSlim`, otherwise with a result of `false`.</returns>
  public Task<bool> WaitAsync(TimeSpan timeout, CancellationToken cancellationToken);
}
