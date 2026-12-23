using System.Threading;

/// <summary>Provides a managed representation of a Win32 `OVERLAPPED` structure, including methods to transfer information from an `System.Threading.Overlapped` instance to a `System.Threading.NativeOverlapped` structure.</summary>
public class Overlapped {

  /// <summary>Gets or sets the object that provides status information on the I/O operation.</summary>
  /// <returns>An object that implements the `System.IAsyncResult` interface.</returns>
  public IAsyncResult AsyncResult { get; set; }

  /// <summary>Gets or sets the 32-bit integer handle to a synchronization event that is signaled when the I/O operation is complete.</summary>
  /// <returns>An `System.Int32` value representing the handle of the synchronization event.</returns>
  public int EventHandle { get; set; }

  /// <summary>Gets or sets the handle to the synchronization event that is signaled when the I/O operation is complete.</summary>
  /// <returns>An `System.IntPtr` representing the handle of the event.</returns>
  public IntPtr EventHandleIntPtr { get; set; }

  /// <summary>Gets or sets the high-order word of the file position at which to start the transfer. The file position is a byte offset from the start of the file.</summary>
  /// <returns>An `System.Int32` value representing the high word of the file position.</returns>
  public int OffsetHigh { get; set; }

  /// <summary>Gets or sets the low-order word of the file position at which to start the transfer. The file position is a byte offset from the start of the file.</summary>
  /// <returns>An `System.Int32` value representing the low word of the file position.</returns>
  public int OffsetLow { get; set; }

  /// <summary>Initializes a new, empty instance of the `System.Threading.Overlapped` class.</summary>
  public Overlapped();

  /// <summary>Initializes a new instance of the `System.Threading.Overlapped` class with the specified file position, the 32-bit integer handle to an event that is signaled when the I/O operation is complete, and an interface through which to return the results of the operation.</summary>
  /// <param name="offsetLo">The low word of the file position at which to start the transfer.</param>
  /// <param name="offsetHi">The high word of the file position at which to start the transfer.</param>
  /// <param name="hEvent">The handle to an event that is signaled when the I/O operation is complete.</param>
  /// <param name="ar">An object that implements the `System.IAsyncResult` interface and provides status information on the I/O operation.</param>
  public Overlapped(int offsetLo, int offsetHi, int hEvent, IAsyncResult ar);

  /// <summary>Initializes a new instance of the `System.Threading.Overlapped` class with the specified file position, the handle to an event that is signaled when the I/O operation is complete, and an interface through which to return the results of the operation.</summary>
  /// <param name="offsetLo">The low word of the file position at which to start the transfer.</param>
  /// <param name="offsetHi">The high word of the file position at which to start the transfer.</param>
  /// <param name="hEvent">The handle to an event that is signaled when the I/O operation is complete.</param>
  /// <param name="ar">An object that implements the `System.IAsyncResult` interface and provides status information on the I/O operation.</param>
  public Overlapped(int offsetLo, int offsetHi, IntPtr hEvent, IAsyncResult ar);

  /// <summary>Frees the unmanaged memory associated with a native overlapped structure allocated by the `erload:System.Threading.Overlapped.Pack` method.</summary>
  /// <param name="nativeOverlappedPtr">A pointer to the `System.Threading.NativeOverlapped` structure to be freed.</param>
  /// <exception cref="T:System.ArgumentNullException">`nativeOverlappedPtr` is `null`.</exception>
  public static void Free(NativeOverlapped* nativeOverlappedPtr);

  /// <summary>Packs the current instance into a `System.Threading.NativeOverlapped` structure, specifying the delegate to be invoked when the asynchronous I/O operation is complete.</summary>
  /// <param name="iocb">An `System.Threading.IOCompletionCallback` delegate that represents the callback method invoked when the asynchronous I/O operation completes.</param>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Threading.Overlapped` has already been packed.</exception>
  /// <returns>An unmanaged pointer to a `System.Threading.NativeOverlapped` structure.</returns>
  public NativeOverlapped* Pack(IOCompletionCallback iocb);

  /// <summary>Packs the current instance into a `System.Threading.NativeOverlapped` structure, specifying a delegate that is invoked when the asynchronous I/O operation is complete and a managed object that serves as a buffer.</summary>
  /// <param name="iocb">An `System.Threading.IOCompletionCallback` delegate that represents the callback method invoked when the asynchronous I/O operation completes.</param>
  /// <param name="userData">An object or array of objects representing the input or output buffer for the operation. Each object represents a buffer, for example an array of bytes.</param>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Threading.Overlapped` has already been packed.</exception>
  /// <returns>An unmanaged pointer to a `System.Threading.NativeOverlapped` structure.</returns>
  public NativeOverlapped* Pack(IOCompletionCallback iocb, object userData);

  /// <summary>Unpacks the specified unmanaged `System.Threading.NativeOverlapped` structure into a managed `System.Threading.Overlapped` object.</summary>
  /// <param name="nativeOverlappedPtr">An unmanaged pointer to a `System.Threading.NativeOverlapped` structure.</param>
  /// <exception cref="T:System.ArgumentNullException">`nativeOverlappedPtr` is `null`.</exception>
  /// <returns>An `System.Threading.Overlapped` object containing the information unpacked from the native structure.</returns>
  public static Overlapped Unpack(NativeOverlapped* nativeOverlappedPtr);

  /// <summary>Packs the current instance into a `System.Threading.NativeOverlapped` structure specifying the delegate to invoke when the asynchronous I/O operation is complete. Does not propagate the calling stack.</summary>
  /// <param name="iocb">An `System.Threading.IOCompletionCallback` delegate that represents the callback method invoked when the asynchronous I/O operation completes.</param>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Threading.Overlapped` has already been packed.</exception>
  /// <returns>An unmanaged pointer to a `System.Threading.NativeOverlapped` structure.</returns>
  public NativeOverlapped* UnsafePack(IOCompletionCallback iocb);

  /// <summary>Packs the current instance into a `System.Threading.NativeOverlapped` structure, specifying the delegate to invoke when the asynchronous I/O operation is complete and the managed object that serves as a buffer. Does not propagate the calling stack.</summary>
  /// <param name="iocb">An `System.Threading.IOCompletionCallback` delegate that represents the callback method invoked when the asynchronous I/O operation completes.</param>
  /// <param name="userData">An object or array of objects representing the input or output buffer for the operation. Each object represents a buffer, for example an array of bytes.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Threading.Overlapped` is already packed.</exception>
  /// <returns>An unmanaged pointer to a `System.Threading.NativeOverlapped` structure.</returns>
  public NativeOverlapped* UnsafePack(IOCompletionCallback iocb, object userData);
}
