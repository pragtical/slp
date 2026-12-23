using System.Threading;

/// <summary>Provides the basic functionality for propagating a synchronization context in various synchronization models.</summary>
public class SynchronizationContext {

  /// <summary>Gets the synchronization context for the current thread.</summary>
  /// <returns>A `System.Threading.SynchronizationContext` object representing the current synchronization context.</returns>
  public static SynchronizationContext Current { get; }

  /// <summary>Creates a new instance of the `System.Threading.SynchronizationContext` class.</summary>
  public SynchronizationContext();

  /// <summary>When overridden in a derived class, creates a copy of the synchronization context.</summary>
  /// <returns>A new `System.Threading.SynchronizationContext` object.</returns>
  public SynchronizationContext CreateCopy();

  /// <summary>Determines if wait notification is required.</summary>
  /// <returns>`true` if wait notification is required; otherwise, `false`.</returns>
  public bool IsWaitNotificationRequired();

  /// <summary>When overridden in a derived class, responds to the notification that an operation has completed.</summary>
  public void OperationCompleted();

  /// <summary>When overridden in a derived class, responds to the notification that an operation has started.</summary>
  public void OperationStarted();

  /// <summary>When overridden in a derived class, dispatches an asynchronous message to a synchronization context.</summary>
  /// <param name="d">The `System.Threading.SendOrPostCallback` delegate to call.</param>
  /// <param name="state">The object passed to the delegate.</param>
  public void Post(SendOrPostCallback d, object state);

  /// <summary>When overridden in a derived class, dispatches a synchronous message to a synchronization context.</summary>
  /// <param name="d">The `System.Threading.SendOrPostCallback` delegate to call.</param>
  /// <param name="state">The object passed to the delegate.</param>
  /// <exception cref="T:System.NotSupportedException">The method was called in a Windows Store app. The implementation of `System.Threading.SynchronizationContext` for Windows Store apps does not support the `System.Threading.SynchronizationContext.Send(System.Threading.SendOrPostCallback,System.Object)` method.</exception>
  public void Send(SendOrPostCallback d, object state);

  /// <summary>Sets the current synchronization context.</summary>
  /// <param name="syncContext">The `System.Threading.SynchronizationContext` object to be set.</param>
  public static void SetSynchronizationContext(SynchronizationContext syncContext);

  /// <summary>Waits for any or all the elements in the specified array to receive a signal.</summary>
  /// <param name="waitHandles">An array of type `System.IntPtr` that contains the native operating system handles.</param>
  /// <param name="waitAll">`true` to wait for all handles; `false` to wait for any handle.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentNullException">`waitHandles` is null.</exception>
  /// <returns>The array index of the object that satisfied the wait.</returns>
  public int Wait(IntPtr[] waitHandles, bool waitAll, int millisecondsTimeout);
}
