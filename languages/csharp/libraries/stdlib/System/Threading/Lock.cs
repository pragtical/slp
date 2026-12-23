using System.Threading;

/// <summary>Provides a mechanism for achieving mutual exclusion in regions of code between different threads.</summary>
public class Lock {

  /// <summary>Gets a value that indicates whether the lock is held by the current thread.</summary>
  /// <returns>`true` if the current thread holds the lock; otherwise, `false`.</returns>
  public bool IsHeldByCurrentThread { get; }

  /// <summary>Initializes a new instance of the `System.Threading.Lock` class.</summary>
  public Lock();

  /// <summary>Enters the lock, waiting if necessary until the lock can be entered.</summary>
  /// <exception cref="T:System.Threading.LockRecursionException">The lock has reached the limit of repeated entries by the current thread. The limit is implementation-defined and is intended to be high enough that it would not be reached in normal situations.</exception>
  public void Enter();

  /// <summary>Enters the lock, waiting if necessary until the lock can be entered.</summary>
  /// <exception cref="T:System.Threading.LockRecursionException">The lock has reached the limit of repeated entries by the current thread. The limit is implementation-defined and is intended to be high enough that it would not be reached in normal situations.</exception>
  /// <returns>A `System.Threading.Lock.Scope` that can be disposed to exit the lock.</returns>
  public Scope EnterScope();

  /// <summary>Exits the lock.</summary>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The current thread does not hold the lock.</exception>
  public void Exit();

  /// <summary>Tries to enter the lock without waiting.</summary>
  /// <exception cref="T:System.Threading.LockRecursionException">The lock has reached the limit of repeated entries by the current thread. The limit is implementation-defined and is intended to be high enough that it would not be reached in normal situations.</exception>
  /// <returns>`true` if the lock was entered by the current thread; otherwise, `false`.</returns>
  public bool TryEnter();

  /// <summary>Tries to enter the lock, waiting if necessary for the specified number of milliseconds until the lock can be entered.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait until the lock can be entered. Specify `System.Threading.Timeout.Infinite` (`-1`) to wait indefinitely, or `0` to not wait.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is less than `-1`.</exception>
  /// <exception cref="T:System.Threading.LockRecursionException">The lock has reached the limit of repeated entries by the current thread. The limit is implementation-defined and is intended to be high enough that it would not be reached in normal situations.</exception>
  /// <returns>`true` if the lock was entered by the current thread; otherwise, `false`.</returns>
  public bool TryEnter(int millisecondsTimeout);

  /// <summary>Tries to enter the lock, waiting if necessary until the lock can be entered or until the specified timeout expires.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait until the lock can be entered. Specify a value that represents `System.Threading.Timeout.Infinite` (`-1`) milliseconds to wait indefinitely, or a value that represents `0` milliseconds to not wait.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout`, after its conversion to an integer millisecond value, represents a value that is less than `-1` milliseconds or greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.Threading.LockRecursionException">The lock has reached the limit of repeated entries by the current thread. The limit is implementation-defined and is intended to be high enough that it would not be reached in normal situations.</exception>
  /// <returns>`true` if the lock was entered by the current thread; otherwise, `false`.</returns>
  public bool TryEnter(TimeSpan timeout);

  /// <summary>Represents a `System.Threading.Lock` that might have been entered.</summary>
  public struct Scope {

    /// <summary>Exits the lock if the `System.Threading.Lock.Scope` represents a lock that was entered.</summary>
    /// <exception cref="T:System.Threading.SynchronizationLockException">The `System.Threading.Lock.Scope` represents a lock that was entered and the current thread does not hold the lock.</exception>
    public void Dispose();
  }
}
