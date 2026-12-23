using System.Threading;

/// <summary>Represents pre-allocated state for native overlapped I/O operations.</summary>
public class PreAllocatedOverlapped {

  /// <summary>Initializes a new instance of the `System.Threading.PreAllocatedOverlapped` class and specifies a delegate to invoke when each asynchronous I/O operation is complete, a user-provided object that provides context, and managed objects that serve as buffers.</summary>
  /// <param name="callback">A delegate that represents the callback method to invoke when each asynchronous I/O operation completes.</param>
  /// <param name="state">A user-supplied object that distinguishes the `System.Threading.NativeOverlapped` instance produced from this object from other `System.Threading.NativeOverlapped` instances. Its value can be `null`.</param>
  /// <param name="pinData">An object or array of objects that represent the input or output buffer for the operations. Each object represents a buffer, such as an array of bytes. Its value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`callback` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This method was called after the `System.Threading.ThreadPoolBoundHandle` was disposed.</exception>
  public PreAllocatedOverlapped(IOCompletionCallback callback, object state, object pinData);

  /// <summary>Frees the resources associated with this `System.Threading.PreAllocatedOverlapped` instance.</summary>
  public void Dispose();

  /// <summary>Initializes a new instance of the `System.Threading.PreAllocatedOverlapped` class, specifying a delegate that is invoked when each asynchronous I/O operation is complete, a user-provided object providing context, and managed objects that serve as buffers.</summary>
  /// <param name="callback">An `System.Threading.IOCompletionCallback` delegate that represents the callback method invoked when each asynchronous I/O operation completes.</param>
  /// <param name="state">A user-provided object that distinguishes `System.Threading.NativeOverlapped` instance produced from this object from other `System.Threading.NativeOverlapped` instances. Can be `null`.</param>
  /// <param name="pinData">An object or array of objects representing the input or output buffer for the operations. Each object represents a buffer, for example an array of bytes. Can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`callback` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This method was called after the `System.Threading.ThreadPoolBoundHandle` was disposed.</exception>
  /// <returns>The new `System.Threading.PreAllocatedOverlapped` instance.</returns>
  public static PreAllocatedOverlapped UnsafeCreate(IOCompletionCallback callback, object state, object pinData);
}
