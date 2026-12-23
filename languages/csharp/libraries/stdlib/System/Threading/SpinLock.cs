using System.Threading;

/// <summary>Provides a mutual exclusion lock primitive where a thread trying to acquire the lock waits in a loop repeatedly checking until the lock becomes available.</summary>
public struct SpinLock {

  /// <summary>Gets whether the lock is currently held by any thread.</summary>
  /// <returns>true if the lock is currently held by any thread; otherwise false.</returns>
  public bool IsHeld { get; }

  /// <summary>Gets whether the lock is held by the current thread.</summary>
  /// <exception cref="T:System.InvalidOperationException">Thread ownership tracking is disabled.</exception>
  /// <returns>true if the lock is held by the current thread; otherwise false.</returns>
  public bool IsHeldByCurrentThread { get; }

  /// <summary>Gets whether thread ownership tracking is enabled for this instance.</summary>
  /// <returns>true if thread ownership tracking is enabled for this instance; otherwise false.</returns>
  public bool IsThreadOwnerTrackingEnabled { get; }

  /// <summary>Initializes a new instance of the `System.Threading.SpinLock` structure with the option to track thread IDs to improve debugging.</summary>
  /// <param name="enableThreadOwnerTracking">Whether to capture and use thread IDs for debugging purposes.</param>
  public SpinLock(bool enableThreadOwnerTracking);

  /// <summary>Acquires the lock in a reliable manner, such that even if an exception occurs within the method call, `lockTaken` can be examined reliably to determine whether the lock was acquired.</summary>
  /// <param name="lockTaken">True if the lock is acquired; otherwise, false. `lockTaken` must be initialized to false prior to calling this method.</param>
  /// <exception cref="T:System.ArgumentException">The `lockTaken` argument must be initialized to false prior to calling Enter.</exception>
  /// <exception cref="T:System.Threading.LockRecursionException">Thread ownership tracking is enabled, and the current thread has already acquired this lock.</exception>
  public void Enter(ref bool lockTaken);

  /// <summary>Releases the lock.</summary>
  /// <exception cref="T:System.Threading.SynchronizationLockException">Thread ownership tracking is enabled, and the current thread is not the owner of this lock.</exception>
  public void Exit();

  /// <summary>Releases the lock.</summary>
  /// <param name="useMemoryBarrier">A Boolean value that indicates whether a memory fence should be issued in order to immediately publish the exit operation to other threads.</param>
  /// <exception cref="T:System.Threading.SynchronizationLockException">Thread ownership tracking is enabled, and the current thread is not the owner of this lock.</exception>
  public void Exit(bool useMemoryBarrier);

  /// <summary>Attempts to acquire the lock in a reliable manner, such that even if an exception occurs within the method call, `lockTaken` can be examined reliably to determine whether the lock was acquired.</summary>
  /// <param name="lockTaken">True if the lock is acquired; otherwise, false. `lockTaken` must be initialized to false prior to calling this method.</param>
  /// <exception cref="T:System.ArgumentException">The `lockTaken` argument must be initialized to false prior to calling TryEnter.</exception>
  /// <exception cref="T:System.Threading.LockRecursionException">Thread ownership tracking is enabled, and the current thread has already acquired this lock.</exception>
  public void TryEnter(ref bool lockTaken);

  /// <summary>Attempts to acquire the lock in a reliable manner, such that even if an exception occurs within the method call, `lockTaken` can be examined reliably to determine whether the lock was acquired.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="lockTaken">True if the lock is acquired; otherwise, false. `lockTaken` must be initialized to false prior to calling this method.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.ArgumentException">The `lockTaken` argument must be initialized to false prior to calling TryEnter.</exception>
  /// <exception cref="T:System.Threading.LockRecursionException">Thread ownership tracking is enabled, and the current thread has already acquired this lock.</exception>
  public void TryEnter(int millisecondsTimeout, ref bool lockTaken);

  /// <summary>Attempts to acquire the lock in a reliable manner, such that even if an exception occurs within the method call, `lockTaken` can be examined reliably to determine whether the lock was acquired.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <param name="lockTaken">True if the lock is acquired; otherwise, false. `lockTaken` must be initialized to false prior to calling this method.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out -or- timeout is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.ArgumentException">The `lockTaken` argument must be initialized to false prior to calling TryEnter.</exception>
  /// <exception cref="T:System.Threading.LockRecursionException">Thread ownership tracking is enabled, and the current thread has already acquired this lock.</exception>
  public void TryEnter(TimeSpan timeout, ref bool lockTaken);
}
