using System.Threading;

/// <summary>Provides a mechanism that synchronizes access to objects.</summary>
public class Monitor {

  /// <summary>Gets the number of times there was contention when trying to take the monitor's lock.</summary>
  /// <returns>The number of times there was contention when trying to take the monitor's lock.</returns>
  public static long LockContentionCount { get; }

  /// <summary>Acquires an exclusive lock on the specified object.</summary>
  /// <param name="obj">The object on which to acquire the monitor lock.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  public static void Enter(object obj);

  /// <summary>Acquires an exclusive lock on the specified object, and atomically sets a value that indicates whether the lock was taken.</summary>
  /// <param name="obj">The object on which to wait.</param>
  /// <param name="lockTaken">The result of the attempt to acquire the lock, passed by reference. The input must be `false`. The output is `true` if the lock is acquired; otherwise, the output is `false`. The output is set even if an exception occurs during the attempt to acquire the lock. Note If no exception occurs, the output of this method is always `true`.</param>
  /// <exception cref="T:System.ArgumentException">The input to `lockTaken` is `true`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  public static void Enter(object obj, ref bool lockTaken);

  /// <summary>Releases an exclusive lock on the specified object.</summary>
  /// <param name="obj">The object on which to release the lock.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The current thread does not own the lock for the specified object.</exception>
  public static void Exit(object obj);

  /// <summary>Determines whether the current thread holds the lock on the specified object.</summary>
  /// <param name="obj">The object to test.</param>
  /// <exception cref="T:System.ArgumentNullException">`obj` is `null`.</exception>
  /// <returns>`true` if the current thread holds the lock on `obj`; otherwise, `false`.</returns>
  public static bool IsEntered(object obj);

  /// <summary>Notifies a thread in the waiting queue of a change in the locked object's state.</summary>
  /// <param name="obj">The object a thread is waiting for.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The calling thread does not own the lock for the specified object.</exception>
  public static void Pulse(object obj);

  /// <summary>Notifies all waiting threads of a change in the object's state.</summary>
  /// <param name="obj">The object that sends the pulse.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The calling thread does not own the lock for the specified object.</exception>
  public static void PulseAll(object obj);

  /// <summary>Attempts to acquire an exclusive lock on the specified object.</summary>
  /// <param name="obj">The object on which to acquire the lock.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <returns>`true` if the current thread acquires the lock; otherwise, `false`.</returns>
  public static bool TryEnter(object obj);

  /// <summary>Attempts to acquire an exclusive lock on the specified object, and atomically sets a value that indicates whether the lock was taken.</summary>
  /// <param name="obj">The object on which to acquire the lock.</param>
  /// <param name="lockTaken">The result of the attempt to acquire the lock, passed by reference. The input must be `false`. The output is `true` if the lock is acquired; otherwise, the output is `false`. The output is set even if an exception occurs during the attempt to acquire the lock.</param>
  /// <exception cref="T:System.ArgumentException">The input to `lockTaken` is `true`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  public static void TryEnter(object obj, ref bool lockTaken);

  /// <summary>Attempts, for the specified number of milliseconds, to acquire an exclusive lock on the specified object.</summary>
  /// <param name="obj">The object on which to acquire the lock.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the lock.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is negative, and not equal to `System.Threading.Timeout.Infinite`.</exception>
  /// <returns>`true` if the current thread acquires the lock; otherwise, `false`.</returns>
  public static bool TryEnter(object obj, int millisecondsTimeout);

  /// <summary>Attempts, for the specified number of milliseconds, to acquire an exclusive lock on the specified object, and atomically sets a value that indicates whether the lock was taken.</summary>
  /// <param name="obj">The object on which to acquire the lock.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the lock.</param>
  /// <param name="lockTaken">The result of the attempt to acquire the lock, passed by reference. The input must be `false`. The output is `true` if the lock is acquired; otherwise, the output is `false`. The output is set even if an exception occurs during the attempt to acquire the lock.</param>
  /// <exception cref="T:System.ArgumentException">The input to `lockTaken` is `true`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is negative, and not equal to `System.Threading.Timeout.Infinite`.</exception>
  public static void TryEnter(object obj, int millisecondsTimeout, ref bool lockTaken);

  /// <summary>Attempts, for the specified amount of time, to acquire an exclusive lock on the specified object.</summary>
  /// <param name="obj">The object on which to acquire the lock.</param>
  /// <param name="timeout">A `System.TimeSpan` representing the amount of time to wait for the lock. A value of -1 millisecond specifies an infinite wait.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `timeout` in milliseconds is negative and is not equal to `System.Threading.Timeout.Infinite` (-1 millisecond), or is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>`true` if the current thread acquires the lock; otherwise, `false`.</returns>
  public static bool TryEnter(object obj, TimeSpan timeout);

  /// <summary>Attempts, for the specified amount of time, to acquire an exclusive lock on the specified object, and atomically sets a value that indicates whether the lock was taken.</summary>
  /// <param name="obj">The object on which to acquire the lock.</param>
  /// <param name="timeout">The amount of time to wait for the lock. A value of -1 millisecond specifies an infinite wait.</param>
  /// <param name="lockTaken">The result of the attempt to acquire the lock, passed by reference. The input must be `false`. The output is `true` if the lock is acquired; otherwise, the output is `false`. The output is set even if an exception occurs during the attempt to acquire the lock.</param>
  /// <exception cref="T:System.ArgumentException">The input to `lockTaken` is `true`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `timeout` in milliseconds is negative and is not equal to `System.Threading.Timeout.Infinite` (-1 millisecond), or is greater than `System.Int32.MaxValue`.</exception>
  public static void TryEnter(object obj, TimeSpan timeout, ref bool lockTaken);

  /// <summary>Releases the lock on an object and blocks the current thread until it reacquires the lock.</summary>
  /// <param name="obj">The object on which to wait.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The calling thread does not own the lock for the specified object.</exception>
  /// <exception cref="T:System.Threading.ThreadInterruptedException">The thread that invokes `Wait` is later interrupted from the waiting state. This happens when another thread calls this thread's `System.Threading.Thread.Interrupt` method.</exception>
  /// <returns>`true` if the call returned because the caller reacquired the lock for the specified object. This method does not return if the lock is not reacquired.</returns>
  public static bool Wait(object obj);

  /// <summary>Releases the lock on an object and blocks the current thread until it reacquires the lock. If the specified time-out interval elapses, the thread enters the ready queue.</summary>
  /// <param name="obj">The object on which to wait.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait before the thread enters the ready queue.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The calling thread does not own the lock for the specified object.</exception>
  /// <exception cref="T:System.Threading.ThreadInterruptedException">The thread that invokes `Wait` is later interrupted from the waiting state. This happens when another thread calls this thread's `System.Threading.Thread.Interrupt` method.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of the `millisecondsTimeout` parameter is negative, and is not equal to `System.Threading.Timeout.Infinite`.</exception>
  /// <returns>`true` if the lock was reacquired before the specified time elapsed; `false` if the lock was reacquired after the specified time elapsed. The method does not return until the lock is reacquired.</returns>
  public static bool Wait(object obj, int millisecondsTimeout);

  /// <summary>Releases the lock on an object and blocks the current thread until it reacquires the lock. If the specified time-out interval elapses, the thread enters the ready queue. This method also specifies whether the synchronization domain for the context (if in a synchronized context) is exited before the wait and reacquired afterward.</summary>
  /// <param name="obj">The object on which to wait.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait before the thread enters the ready queue.</param>
  /// <param name="exitContext">`true` to exit and reacquire the synchronization domain for the context (if in a synchronized context) before the wait; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.Threading.SynchronizationLockException">`Wait` is not invoked from within a synchronized block of code.</exception>
  /// <exception cref="T:System.Threading.ThreadInterruptedException">The thread that invokes `Wait` is later interrupted from the waiting state. This happens when another thread calls this thread's `System.Threading.Thread.Interrupt` method.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of the `millisecondsTimeout` parameter is negative, and is not equal to `System.Threading.Timeout.Infinite`.</exception>
  /// <returns>`true` if the lock was reacquired before the specified time elapsed; `false` if the lock was reacquired after the specified time elapsed. The method does not return until the lock is reacquired.</returns>
  public static bool Wait(object obj, int millisecondsTimeout, bool exitContext);

  /// <summary>Releases the lock on an object and blocks the current thread until it reacquires the lock. If the specified time-out interval elapses, the thread enters the ready queue.</summary>
  /// <param name="obj">The object on which to wait.</param>
  /// <param name="timeout">A `System.TimeSpan` representing the amount of time to wait before the thread enters the ready queue.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The calling thread does not own the lock for the specified object.</exception>
  /// <exception cref="T:System.Threading.ThreadInterruptedException">The thread that invokes `Wait` is later interrupted from the waiting state. This happens when another thread calls this thread's `System.Threading.Thread.Interrupt` method.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of the `timeout` parameter in milliseconds is negative and does not represent `System.Threading.Timeout.Infinite` (-1 millisecond), or is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>`true` if the lock was reacquired before the specified time elapsed; `false` if the lock was reacquired after the specified time elapsed. The method does not return until the lock is reacquired.</returns>
  public static bool Wait(object obj, TimeSpan timeout);

  /// <summary>Releases the lock on an object and blocks the current thread until it reacquires the lock. If the specified time-out interval elapses, the thread enters the ready queue. Optionally exits the synchronization domain for the synchronized context before the wait and reacquires the domain afterward.</summary>
  /// <param name="obj">The object on which to wait.</param>
  /// <param name="timeout">A `System.TimeSpan` representing the amount of time to wait before the thread enters the ready queue.</param>
  /// <param name="exitContext">`true` to exit and reacquire the synchronization domain for the context (if in a synchronized context) before the wait; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.Threading.SynchronizationLockException">`Wait` is not invoked from within a synchronized block of code.</exception>
  /// <exception cref="T:System.Threading.ThreadInterruptedException">The thread that invokes Wait is later interrupted from the waiting state. This happens when another thread calls this thread's `System.Threading.Thread.Interrupt` method.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `timeout` parameter is negative and does not represent `System.Threading.Timeout.Infinite` (-1 millisecond), or is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>`true` if the lock was reacquired before the specified time elapsed; `false` if the lock was reacquired after the specified time elapsed. The method does not return until the lock is reacquired.</returns>
  public static bool Wait(object obj, TimeSpan timeout, bool exitContext);
}
