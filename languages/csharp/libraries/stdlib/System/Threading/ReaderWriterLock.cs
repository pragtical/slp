using System.Threading;

/// <summary>Defines a lock that supports single writers and multiple readers.</summary>
public class ReaderWriterLock : CriticalFinalizerObject {

  /// <summary>Gets a value indicating whether the current thread holds a reader lock.</summary>
  /// <returns>`true` if the current thread holds a reader lock; otherwise, `false`.</returns>
  public bool IsReaderLockHeld { get; }

  /// <summary>Gets a value indicating whether the current thread holds the writer lock.</summary>
  /// <returns>`true` if the current thread holds the writer lock; otherwise, `false`.</returns>
  public bool IsWriterLockHeld { get; }

  /// <summary>Gets the current sequence number.</summary>
  /// <returns>The current sequence number.</returns>
  public int WriterSeqNum { get; }

  /// <summary>Initializes a new instance of the `System.Threading.ReaderWriterLock` class.</summary>
  public ReaderWriterLock();

  /// <summary>Acquires a reader lock, using an `System.Int32` value for the time-out.</summary>
  /// <param name="millisecondsTimeout">The time-out in milliseconds.</param>
  /// <exception cref="T:System.ApplicationException">`millisecondsTimeout` expires before the lock request is granted.</exception>
  public void AcquireReaderLock(int millisecondsTimeout);

  /// <summary>Acquires a reader lock, using a `System.TimeSpan` value for the time-out.</summary>
  /// <param name="timeout">A `TimeSpan` specifying the time-out period.</param>
  /// <exception cref="T:System.ApplicationException">`timeout` expires before the lock request is granted.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` specifies a negative value other than -1 milliseconds.</exception>
  public void AcquireReaderLock(TimeSpan timeout);

  /// <summary>Acquires the writer lock, using an `System.Int32` value for the time-out.</summary>
  /// <param name="millisecondsTimeout">The time-out in milliseconds.</param>
  /// <exception cref="T:System.ApplicationException">`millisecondsTimeout` expires before the lock request is granted.</exception>
  public void AcquireWriterLock(int millisecondsTimeout);

  /// <summary>Acquires the writer lock, using a `System.TimeSpan` value for the time-out.</summary>
  /// <param name="timeout">The `TimeSpan` specifying the time-out period.</param>
  /// <exception cref="T:System.ApplicationException">`timeout` expires before the lock request is granted.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` specifies a negative value other than -1 milliseconds.</exception>
  public void AcquireWriterLock(TimeSpan timeout);

  /// <summary>Indicates whether the writer lock has been granted to any thread since the sequence number was obtained.</summary>
  /// <param name="seqNum">The sequence number.</param>
  /// <returns>`true` if the writer lock has been granted to any thread since the sequence number was obtained; otherwise, `false`.</returns>
  public bool AnyWritersSince(int seqNum);

  /// <summary>Restores the lock status of the thread to what it was before `System.Threading.ReaderWriterLock.UpgradeToWriterLock(System.Int32)` was called.</summary>
  /// <param name="lockCookie">A `System.Threading.LockCookie` returned by `System.Threading.ReaderWriterLock.UpgradeToWriterLock(System.Int32)`.</param>
  /// <exception cref="T:System.ApplicationException">The thread does not have the writer lock.</exception>
  /// <exception cref="T:System.NullReferenceException">The address of `lockCookie` is a null pointer.</exception>
  public void DowngradeFromWriterLock(ref LockCookie lockCookie);

  /// <summary>Releases the lock, regardless of the number of times the thread acquired the lock.</summary>
  /// <returns>A `System.Threading.LockCookie` value representing the released lock.</returns>
  public LockCookie ReleaseLock();

  /// <summary>Decrements the lock count.</summary>
  /// <exception cref="T:System.ApplicationException">The thread does not have any reader or writer locks.</exception>
  public void ReleaseReaderLock();

  /// <summary>Decrements the lock count on the writer lock.</summary>
  /// <exception cref="T:System.ApplicationException">The thread does not have the writer lock.</exception>
  public void ReleaseWriterLock();

  /// <summary>Restores the lock status of the thread to what it was before calling `System.Threading.ReaderWriterLock.ReleaseLock`.</summary>
  /// <param name="lockCookie">A `System.Threading.LockCookie` returned by `System.Threading.ReaderWriterLock.ReleaseLock`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `lockCookie` is a null pointer.</exception>
  public void RestoreLock(ref LockCookie lockCookie);

  /// <summary>Upgrades a reader lock to the writer lock, using an `System.Int32` value for the time-out.</summary>
  /// <param name="millisecondsTimeout">The time-out in milliseconds.</param>
  /// <exception cref="T:System.ApplicationException">`millisecondsTimeout` expires before the lock request is granted.</exception>
  /// <returns>A `System.Threading.LockCookie` value.</returns>
  public LockCookie UpgradeToWriterLock(int millisecondsTimeout);

  /// <summary>Upgrades a reader lock to the writer lock, using a `TimeSpan` value for the time-out.</summary>
  /// <param name="timeout">The `TimeSpan` specifying the time-out period.</param>
  /// <exception cref="T:System.ApplicationException">`timeout` expires before the lock request is granted.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` specifies a negative value other than -1 milliseconds.</exception>
  /// <returns>A `System.Threading.LockCookie` value.</returns>
  public LockCookie UpgradeToWriterLock(TimeSpan timeout);
}
