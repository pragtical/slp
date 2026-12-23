using System.Threading;

/// <summary>Represents a lock that is used to manage access to a resource, allowing multiple threads for reading or exclusive access for writing.</summary>
public class ReaderWriterLockSlim {

  /// <summary>Gets the total number of unique threads that have entered the lock in read mode.</summary>
  /// <returns>The number of unique threads that have entered the lock in read mode.</returns>
  public int CurrentReadCount { get; }

  /// <summary>Gets a value that indicates whether the current thread has entered the lock in read mode.</summary>
  /// <returns>`true` if the current thread has entered read mode; otherwise, `false`.</returns>
  public bool IsReadLockHeld { get; }

  /// <summary>Gets a value that indicates whether the current thread has entered the lock in upgradeable mode.</summary>
  /// <returns>`true` if the current thread has entered upgradeable mode; otherwise, `false`.</returns>
  public bool IsUpgradeableReadLockHeld { get; }

  /// <summary>Gets a value that indicates whether the current thread has entered the lock in write mode.</summary>
  /// <returns>`true` if the current thread has entered write mode; otherwise, `false`.</returns>
  public bool IsWriteLockHeld { get; }

  /// <summary>Gets a value that indicates the recursion policy for the current `System.Threading.ReaderWriterLockSlim` object.</summary>
  /// <returns>One of the enumeration values that specifies the lock recursion policy.</returns>
  public LockRecursionPolicy RecursionPolicy { get; }

  /// <summary>Gets the number of times the current thread has entered the lock in read mode, as an indication of recursion.</summary>
  /// <returns>0 (zero) if the current thread has not entered read mode, 1 if the thread has entered read mode but has not entered it recursively, or n if the thread has entered the lock recursively n - 1 times.</returns>
  public int RecursiveReadCount { get; }

  /// <summary>Gets the number of times the current thread has entered the lock in upgradeable mode, as an indication of recursion.</summary>
  /// <returns>0 if the current thread has not entered upgradeable mode, 1 if the thread has entered upgradeable mode but has not entered it recursively, or n if the thread has entered upgradeable mode recursively n - 1 times.</returns>
  public int RecursiveUpgradeCount { get; }

  /// <summary>Gets the number of times the current thread has entered the lock in write mode, as an indication of recursion.</summary>
  /// <returns>0 if the current thread has not entered write mode, 1 if the thread has entered write mode but has not entered it recursively, or n if the thread has entered write mode recursively n - 1 times.</returns>
  public int RecursiveWriteCount { get; }

  /// <summary>Gets the total number of threads that are waiting to enter the lock in read mode.</summary>
  /// <returns>The total number of threads that are waiting to enter read mode.</returns>
  public int WaitingReadCount { get; }

  /// <summary>Gets the total number of threads that are waiting to enter the lock in upgradeable mode.</summary>
  /// <returns>The total number of threads that are waiting to enter upgradeable mode.</returns>
  public int WaitingUpgradeCount { get; }

  /// <summary>Gets the total number of threads that are waiting to enter the lock in write mode.</summary>
  /// <returns>The total number of threads that are waiting to enter write mode.</returns>
  public int WaitingWriteCount { get; }

  /// <summary>Initializes a new instance of the `System.Threading.ReaderWriterLockSlim` class with default property values.</summary>
  public ReaderWriterLockSlim();

  /// <summary>Initializes a new instance of the `System.Threading.ReaderWriterLockSlim` class, specifying the lock recursion policy.</summary>
  /// <param name="recursionPolicy">One of the enumeration values that specifies the lock recursion policy.</param>
  public ReaderWriterLockSlim(LockRecursionPolicy recursionPolicy);

  /// <summary>Releases all resources used by the current instance of the `System.Threading.ReaderWriterLockSlim` class.</summary>
  /// <exception cref="T:System.Threading.SynchronizationLockException">`System.Threading.ReaderWriterLockSlim.WaitingReadCount` is greater than zero. -or- `System.Threading.ReaderWriterLockSlim.WaitingUpgradeCount` is greater than zero. -or- `System.Threading.ReaderWriterLockSlim.WaitingWriteCount` is greater than zero.</exception>
  public void Dispose();

  /// <summary>Tries to enter the lock in read mode.</summary>
  /// <exception cref="T:System.Threading.LockRecursionException">The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion`, and the current thread has attempted to acquire the read lock when it already holds the read lock. -or- The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion`, and the current thread has attempted to acquire the read lock when it already holds the write lock. -or- The recursion number would exceed the capacity of the counter. This limit is so large that applications should never encounter this exception.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ReaderWriterLockSlim` object has been disposed.</exception>
  public void EnterReadLock();

  /// <summary>Tries to enter the lock in upgradeable mode.</summary>
  /// <exception cref="T:System.Threading.LockRecursionException">The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion` and the current thread has already entered the lock in any mode. -or- The current thread has entered read mode, so trying to enter upgradeable mode would create the possibility of a deadlock. -or- The recursion number would exceed the capacity of the counter. The limit is so large that applications should never encounter it.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ReaderWriterLockSlim` object has been disposed.</exception>
  public void EnterUpgradeableReadLock();

  /// <summary>Tries to enter the lock in write mode.</summary>
  /// <exception cref="T:System.Threading.LockRecursionException">The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion` and the current thread has already entered the lock in any mode. -or- The current thread has entered read mode and doesn't already own a write lock, so trying to enter the lock in write mode would create the possibility of a deadlock. -or- The recursion number would exceed the capacity of the counter. The limit is so large that applications should never encounter it.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ReaderWriterLockSlim` object has been disposed.</exception>
  public void EnterWriteLock();

  /// <summary>Reduces the recursion count for read mode, and exits read mode if the resulting count is 0 (zero).</summary>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The current thread has not entered the lock in read mode.</exception>
  public void ExitReadLock();

  /// <summary>Reduces the recursion count for upgradeable mode, and exits upgradeable mode if the resulting count is 0 (zero).</summary>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The current thread has not entered the lock in upgradeable mode.</exception>
  public void ExitUpgradeableReadLock();

  /// <summary>Reduces the recursion count for write mode, and exits write mode if the resulting count is 0 (zero).</summary>
  /// <exception cref="T:System.Threading.SynchronizationLockException">The current thread has not entered the lock in write mode.</exception>
  public void ExitWriteLock();

  /// <summary>Tries to enter the lock in read mode, with an optional integer time-out.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or -1 (`System.Threading.Timeout.Infinite`) to wait indefinitely.</param>
  /// <exception cref="T:System.Threading.LockRecursionException">The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion` and the current thread has already entered the lock. -or- The recursion number would exceed the capacity of the counter. The limit is so large that applications should never encounter it.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `millisecondsTimeout` is negative, but it is not equal to `System.Threading.Timeout.Infinite` (-1), which is the only negative value allowed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ReaderWriterLockSlim` object has been disposed.</exception>
  /// <returns>`true` if the calling thread entered read mode, otherwise, `false`.</returns>
  public bool TryEnterReadLock(int millisecondsTimeout);

  /// <summary>Tries to enter the lock in read mode, with an optional time-out.</summary>
  /// <param name="timeout">The interval to wait, or -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.Threading.LockRecursionException">The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion` and the current thread has already entered the lock. -or- The recursion number would exceed the capacity of the counter. The limit is so large that applications should never encounter it.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `timeout` is negative, but it is not equal to -1 milliseconds, which is the only negative value allowed. -or- The value of `timeout` is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ReaderWriterLockSlim` object has been disposed.</exception>
  /// <returns>`true` if the calling thread entered read mode, otherwise, `false`.</returns>
  public bool TryEnterReadLock(TimeSpan timeout);

  /// <summary>Tries to enter the lock in upgradeable mode, with an optional time-out.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or -1 (`System.Threading.Timeout.Infinite`) to wait indefinitely.</param>
  /// <exception cref="T:System.Threading.LockRecursionException">The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion` and the current thread has already entered the lock. -or- The current thread initially entered the lock in read mode, and therefore trying to enter upgradeable mode would create the possibility of a deadlock. -or- The recursion number would exceed the capacity of the counter. The limit is so large that applications should never encounter it.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `millisecondsTimeout` is negative, but it is not equal to `System.Threading.Timeout.Infinite` (-1), which is the only negative value allowed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ReaderWriterLockSlim` object has been disposed.</exception>
  /// <returns>`true` if the calling thread entered upgradeable mode, otherwise, `false`.</returns>
  public bool TryEnterUpgradeableReadLock(int millisecondsTimeout);

  /// <summary>Tries to enter the lock in upgradeable mode, with an optional time-out.</summary>
  /// <param name="timeout">The interval to wait, or -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.Threading.LockRecursionException">The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion` and the current thread has already entered the lock. -or- The current thread initially entered the lock in read mode, and therefore trying to enter upgradeable mode would create the possibility of a deadlock. -or- The recursion number would exceed the capacity of the counter. The limit is so large that applications should never encounter it.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `timeout` is negative, but it is not equal to -1 milliseconds, which is the only negative value allowed. -or- The value of `timeout` is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ReaderWriterLockSlim` object has been disposed.</exception>
  /// <returns>`true` if the calling thread entered upgradeable mode, otherwise, `false`.</returns>
  public bool TryEnterUpgradeableReadLock(TimeSpan timeout);

  /// <summary>Tries to enter the lock in write mode, with an optional time-out.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or -1 (`System.Threading.Timeout.Infinite`) to wait indefinitely.</param>
  /// <exception cref="T:System.Threading.LockRecursionException">The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion` and the current thread has already entered the lock. -or- The current thread initially entered the lock in read mode, and therefore trying to enter write mode would create the possibility of a deadlock. -or- The recursion number would exceed the capacity of the counter. The limit is so large that applications should never encounter it.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `millisecondsTimeout` is negative, but it is not equal to `System.Threading.Timeout.Infinite` (-1), which is the only negative value allowed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ReaderWriterLockSlim` object has been disposed.</exception>
  /// <returns>`true` if the calling thread entered write mode, otherwise, `false`.</returns>
  public bool TryEnterWriteLock(int millisecondsTimeout);

  /// <summary>Tries to enter the lock in write mode, with an optional time-out.</summary>
  /// <param name="timeout">The interval to wait, or -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.Threading.LockRecursionException">The `System.Threading.ReaderWriterLockSlim.RecursionPolicy` property is `System.Threading.LockRecursionPolicy.NoRecursion` and the current thread has already entered the lock. -or- The current thread initially entered the lock in read mode, and therefore trying to enter write mode would create the possibility of a deadlock. -or- The recursion number would exceed the capacity of the counter. The limit is so large that applications should never encounter it.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `timeout` is negative, but it is not equal to -1 milliseconds, which is the only negative value allowed. -or- The value of `timeout` is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.ReaderWriterLockSlim` object has been disposed.</exception>
  /// <returns>`true` if the calling thread entered write mode, otherwise, `false`.</returns>
  public bool TryEnterWriteLock(TimeSpan timeout);
}
