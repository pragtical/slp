using System.Threading;

/// <summary>Represents an I/O handle that is bound to the system thread pool and enables low-level components to receive notifications for asynchronous I/O operations.</summary>
public class ThreadPoolBoundHandle {

  /// <summary>Gets the bound operating system handle.</summary>
  /// <returns>An object that holds the bound operating system handle.</returns>
  public SafeHandle Handle { get; }

  /// <summary>Returns an unmanaged pointer to a `System.Threading.NativeOverlapped` structure, specifying a delegate that is invoked when the asynchronous I/O operation is complete, a user-provided object that supplies context, and managed objects that serve as buffers.</summary>
  /// <param name="callback">A delegate that represents the callback method to invoke when the asynchronous I/O operation completes.</param>
  /// <param name="state">A user-provided object that distinguishes this `System.Threading.NativeOverlapped` instance from other `System.Threading.NativeOverlapped` instances.</param>
  /// <param name="pinData">An object or array of objects that represent the input or output buffer for the operation, or `null`. Each object represents a buffer, such an array of bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`callback` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This method was called after the `System.Threading.ThreadPoolBoundHandle` object was disposed.</exception>
  /// <returns>An unmanaged pointer to a `System.Threading.NativeOverlapped` structure.</returns>
  public NativeOverlapped* AllocateNativeOverlapped(IOCompletionCallback callback, object state, object pinData);

  /// <summary>Returns an unmanaged pointer to a `System.Threading.NativeOverlapped` structure using the callback state and buffers associated with the specified `System.Threading.PreAllocatedOverlapped` object.</summary>
  /// <param name="preAllocated">An object from which to create the `System.Threading.NativeOverlapped` pointer.</param>
  /// <exception cref="T:System.ArgumentNullException">`preAllocated` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`preAllocated` is currently in use for another I/O operation.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This method was called after the `System.Threading.ThreadPoolBoundHandle` was disposed. -or- This method was called after `preAllocated` was disposed.</exception>
  /// <returns>An unmanaged pointer to a `System.Threading.NativeOverlapped` structure.</returns>
  public NativeOverlapped* AllocateNativeOverlapped(PreAllocatedOverlapped preAllocated);

  /// <summary>Returns a `System.Threading.ThreadPoolBoundHandle` for the specified handle, which is bound to the system thread pool.</summary>
  /// <param name="handle">An object that holds the operating system handle. The handle must have been opened for overlapped I/O in unmanaged code.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`handle` has been disposed. -or- `handle` does not refer to a valid I/O handle. -or- `handle` refers to a handle that has not been opened for overlapped I/O. -or- `handle` refers to a handle that has already been bound.</exception>
  /// <returns>A `System.Threading.ThreadPoolBoundHandle` for `handle`, which is bound to the system thread pool.</returns>
  public static ThreadPoolBoundHandle BindHandle(SafeHandle handle);

  /// <summary>Releases all unmanaged resources used by the `System.Threading.ThreadPoolBoundHandle` instance.</summary>
  public void Dispose();

  /// <summary>Frees the memory associated with a `System.Threading.NativeOverlapped` structure allocated by the `erload:System.Threading.ThreadPoolBoundHandle.AllocateNativeOverlapped` method.</summary>
  /// <param name="overlapped">An unmanaged pointer to the `System.Threading.NativeOverlapped` structure to be freed.</param>
  /// <exception cref="T:System.ArgumentNullException">`overlapped` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This method was called after the `System.Threading.ThreadPoolBoundHandle` object was disposed.</exception>
  public void FreeNativeOverlapped(NativeOverlapped* overlapped);

  /// <summary>Returns the user-provided object that was specified when the `System.Threading.NativeOverlapped` instance was allocated by calling the `System.Threading.ThreadPoolBoundHandle.AllocateNativeOverlapped(System.Threading.IOCompletionCallback,System.Object,System.Object)` method.</summary>
  /// <param name="overlapped">An unmanaged pointer to the `System.Threading.NativeOverlapped` structure from which to return the associated user-provided object.</param>
  /// <exception cref="T:System.ArgumentNullException">`overlapped` is `null`.</exception>
  /// <returns>A user-provided object that distinguishes this `System.Threading.NativeOverlapped` instance from other `System.Threading.NativeOverlapped` instances, or `null` if one was not specified when the instance was allocated by calling the `erload:System.Threading.ThreadPoolBoundHandle.AllocateNativeOverlapped` method.</returns>
  public static object GetNativeOverlappedState(NativeOverlapped* overlapped);

  /// <summary>Returns an unmanaged pointer to a `System.Threading.NativeOverlapped` structure, specifying a delegate that is invoked when the asynchronous I/O operation is complete, a user-provided object providing context, and managed objects that serve as buffers.</summary>
  /// <param name="callback">An `System.Threading.IOCompletionCallback` delegate that represents the callback method invoked when the asynchronous I/O operation completes.</param>
  /// <param name="state">A user-provided object that distinguishes this `System.Threading.NativeOverlapped` from other `System.Threading.NativeOverlapped` instances. Can be `null`.</param>
  /// <param name="pinData">An object or array of objects representing the input or output buffer for the operation. Each object represents a buffer, for example an array of bytes. Can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`callback` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This method was called after the `System.Threading.ThreadPoolBoundHandle` was disposed.</exception>
  /// <returns>An unmanaged pointer to a `System.Threading.NativeOverlapped` structure.</returns>
  public NativeOverlapped* UnsafeAllocateNativeOverlapped(IOCompletionCallback callback, object state, object pinData);
}
