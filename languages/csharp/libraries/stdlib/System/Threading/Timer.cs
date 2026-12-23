using System.Threading;

/// <summary>Provides a mechanism for executing a method on a thread pool thread at specified intervals. This class cannot be inherited.</summary>
public class Timer : MarshalByRefObject {

  /// <summary>Gets the number of timers that are currently active. An active timer is registered to tick at some point in the future, and has not yet been canceled.</summary>
  /// <returns>The number of timers that are currently active.</returns>
  public static long ActiveCount { get; }

  /// <summary>Initializes a new instance of the `System.Threading.Timer` class with an infinite period and an infinite due time, using the newly created `System.Threading.Timer` object as the state object.</summary>
  /// <param name="callback">A `System.Threading.TimerCallback` delegate representing a method to be executed.</param>
  public Timer(TimerCallback callback);

  /// <summary>Initializes a new instance of the `Timer` class, using a 32-bit signed integer to specify the time interval.</summary>
  /// <param name="callback">A `System.Threading.TimerCallback` delegate representing a method to be executed.</param>
  /// <param name="state">An object containing information to be used by the callback method, or `null`.</param>
  /// <param name="dueTime">The amount of time to delay before `callback` is invoked, in milliseconds. Specify `System.Threading.Timeout.Infinite` to prevent the timer from starting. Specify zero (0) to start the timer immediately.</param>
  /// <param name="period">The time interval between invocations of `callback`, in milliseconds. Specify `System.Threading.Timeout.Infinite` to disable periodic signaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `dueTime` or `period` parameter is negative and is not equal to `System.Threading.Timeout.Infinite`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `callback` parameter is `null`.</exception>
  public Timer(TimerCallback callback, object state, int dueTime, int period);

  /// <summary>Initializes a new instance of the `Timer` class, using 64-bit signed integers to measure time intervals.</summary>
  /// <param name="callback">A `System.Threading.TimerCallback` delegate representing a method to be executed.</param>
  /// <param name="state">An object containing information to be used by the callback method, or `null`.</param>
  /// <param name="dueTime">The amount of time to delay before `callback` is invoked, in milliseconds. Specify `System.Threading.Timeout.Infinite` to prevent the timer from starting. Specify zero (0) to start the timer immediately.</param>
  /// <param name="period">The time interval between invocations of `callback`, in milliseconds. Specify `System.Threading.Timeout.Infinite` to disable periodic signaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `dueTime` or `period` parameter is negative and is not equal to `System.Threading.Timeout.Infinite`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `dueTime` or `period` parameter is greater than 4294967294.</exception>
  public Timer(TimerCallback callback, object state, long dueTime, long period);

  /// <summary>Initializes a new instance of the `Timer` class, using `System.TimeSpan` values to measure time intervals.</summary>
  /// <param name="callback">A delegate representing a method to be executed.</param>
  /// <param name="state">An object containing information to be used by the callback method, or `null`.</param>
  /// <param name="dueTime">The amount of time to delay before the `callback` is invoked. Specify `System.Threading.Timeout.InfiniteTimeSpan` to prevent the timer from starting. Specify `System.TimeSpan.Zero` to start the timer immediately.</param>
  /// <param name="period">The time interval between invocations of `callback`. Specify `System.Threading.Timeout.InfiniteTimeSpan` to disable periodic signaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of milliseconds in the value of `dueTime` or `period` is negative and not equal to `System.Threading.Timeout.Infinite`, or is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `callback` parameter is `null`.</exception>
  public Timer(TimerCallback callback, object state, TimeSpan dueTime, TimeSpan period);

  /// <summary>Initializes a new instance of the `Timer` class, using 32-bit unsigned integers to measure time intervals.</summary>
  /// <param name="callback">A delegate representing a method to be executed.</param>
  /// <param name="state">An object containing information to be used by the callback method, or `null`.</param>
  /// <param name="dueTime">The amount of time to delay before `callback` is invoked, in milliseconds. Specify `System.Threading.Timeout.Infinite` to prevent the timer from starting. Specify zero (0) to start the timer immediately.</param>
  /// <param name="period">The time interval between invocations of `callback`, in milliseconds. Specify `System.Threading.Timeout.Infinite` to disable periodic signaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `dueTime` or `period` parameter is negative and is not equal to `System.Threading.Timeout.Infinite`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `callback` parameter is `null`.</exception>
  public Timer(TimerCallback callback, object state, uint dueTime, uint period);

  /// <summary>Changes the start time and the interval between method invocations for a timer, using 32-bit signed integers to measure time intervals.</summary>
  /// <param name="dueTime">The amount of time to delay before the invoking the callback method specified when the `System.Threading.Timer` was constructed, in milliseconds. Specify `System.Threading.Timeout.Infinite` to prevent the timer from restarting. Specify zero (0) to restart the timer immediately.</param>
  /// <param name="period">The time interval between invocations of the callback method specified when the `System.Threading.Timer` was constructed, in milliseconds. Specify `System.Threading.Timeout.Infinite` to disable periodic signaling.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Timer` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `dueTime` or `period` parameter is negative and is not equal to `System.Threading.Timeout.Infinite`.</exception>
  /// <returns>`true` if the timer was successfully updated; otherwise, `false`.</returns>
  public bool Change(int dueTime, int period);

  /// <summary>Changes the start time and the interval between method invocations for a timer, using 64-bit signed integers to measure time intervals.</summary>
  /// <param name="dueTime">The amount of time to delay before the invoking the callback method specified when the `System.Threading.Timer` was constructed, in milliseconds. Specify `System.Threading.Timeout.Infinite` to prevent the timer from restarting. Specify zero (0) to restart the timer immediately. This value must be less than or equal to 4294967294.</param>
  /// <param name="period">The time interval between invocations of the callback method specified when the `System.Threading.Timer` was constructed, in milliseconds. Specify `System.Threading.Timeout.Infinite` to disable periodic signaling.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Timer` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`dueTime` or `period` is less than -1. -or- `dueTime` or `period` is greater than 4294967294.</exception>
  /// <returns>`true` if the timer was successfully updated; otherwise, `false`.</returns>
  public bool Change(long dueTime, long period);

  /// <summary>Changes the start time and the interval between method invocations for a timer, using `System.TimeSpan` values to measure time intervals.</summary>
  /// <param name="dueTime">A `System.TimeSpan` representing the amount of time to delay before invoking the callback method specified when the `System.Threading.Timer` was constructed. Specify `System.Threading.Timeout.InfiniteTimeSpan` to prevent the timer from restarting. Specify `System.TimeSpan.Zero` to restart the timer immediately.</param>
  /// <param name="period">The time interval between invocations of the callback method specified when the `System.Threading.Timer` was constructed. Specify `System.Threading.Timeout.InfiniteTimeSpan` to disable periodic signaling.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Timer` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `dueTime` or `period` parameter, in milliseconds, is less than -1.</exception>
  /// <exception cref="T:System.NotSupportedException">The `dueTime` or `period` parameter, in milliseconds, is greater than 4294967294.</exception>
  /// <returns>`true` if the timer was successfully updated; otherwise, `false`.</returns>
  public bool Change(TimeSpan dueTime, TimeSpan period);

  /// <summary>Changes the start time and the interval between method invocations for a timer, using 32-bit unsigned integers to measure time intervals.</summary>
  /// <param name="dueTime">The amount of time to delay before the invoking the callback method specified when the `System.Threading.Timer` was constructed, in milliseconds. Specify `System.Threading.Timeout.Infinite` to prevent the timer from restarting. Specify zero (0) to restart the timer immediately.</param>
  /// <param name="period">The time interval between invocations of the callback method specified when the `System.Threading.Timer` was constructed, in milliseconds. Specify `System.Threading.Timeout.Infinite` to disable periodic signaling.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Timer` has already been disposed.</exception>
  /// <returns>`true` if the timer was successfully updated; otherwise, `false`.</returns>
  public bool Change(uint dueTime, uint period);

  /// <summary>Releases all resources used by the current instance of `System.Threading.Timer`.</summary>
  public void Dispose();

  /// <summary>Releases all resources used by the current instance of `System.Threading.Timer` and signals when the timer has been disposed of.</summary>
  /// <param name="notifyObject">The `System.Threading.WaitHandle` to be signaled when the `Timer` has been disposed of.</param>
  /// <exception cref="T:System.ArgumentNullException">The `notifyObject` parameter is `null`.</exception>
  /// <returns>`true` if the function succeeds; otherwise, `false`.</returns>
  public bool Dispose(WaitHandle notifyObject);

  /// <summary>Releases all resources used by the current instance of `System.Threading.Timer`.</summary>
  /// <returns>A `System.Threading.Tasks.ValueTask` that completes when all work associated with the timer has ceased.</returns>
  public ValueTask DisposeAsync();
}
