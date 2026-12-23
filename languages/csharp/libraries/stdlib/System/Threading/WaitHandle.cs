using System.Threading;

/// <summary>Encapsulates operating system-specific objects that wait for exclusive access to shared resources.</summary>
public class WaitHandle : MarshalByRefObject {

  /// <summary>Indicates that a `System.Threading.WaitHandle.WaitAny(System.Threading.WaitHandle[],System.Int32,System.Boolean)` operation timed out before any of the wait handles were signaled. This field is constant.</summary>
  public const int WaitTimeout;

  /// <summary>Gets or sets the native operating system handle.</summary>
  /// <returns>An `System.IntPtr` representing the native operating system handle. The default is the value of the `System.Threading.WaitHandle.InvalidHandle` field.</returns>
  public IntPtr Handle { get; set; }

  /// <summary>Gets or sets the native operating system handle.</summary>
  /// <returns>A `Microsoft.Win32.SafeHandles.SafeWaitHandle` representing the native operating system handle.</returns>
  public SafeWaitHandle SafeWaitHandle { get; set; }

  /// <summary>Releases all resources held by the current `System.Threading.WaitHandle`.</summary>
  public void Close();

  /// <summary>Releases all resources used by the current instance of the `System.Threading.WaitHandle` class.</summary>
  public void Dispose();

  /// <summary>Signals one `System.Threading.WaitHandle` and waits on another.</summary>
  /// <param name="toSignal">The `System.Threading.WaitHandle` to signal.</param>
  /// <param name="toWaitOn">The `System.Threading.WaitHandle` to wait on.</param>
  /// <exception cref="T:System.ArgumentNullException">`toSignal` is `null`. -or- `toWaitOn` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The method was called on a thread in `System.Threading.ApartmentState.STA` state.</exception>
  /// <exception cref="T:System.InvalidOperationException">`toSignal` is a semaphore, and it already has a full count.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <returns>`true` if both the signal and the wait complete successfully; if the wait does not complete, the method does not return.</returns>
  public static bool SignalAndWait(WaitHandle toSignal, WaitHandle toWaitOn);

  /// <summary>Signals one `System.Threading.WaitHandle` and waits on another, specifying a time-out interval as a 32-bit signed integer and specifying whether to exit the synchronization domain for the context before entering the wait.</summary>
  /// <param name="toSignal">The `System.Threading.WaitHandle` to signal.</param>
  /// <param name="toWaitOn">The `System.Threading.WaitHandle` to wait on.</param>
  /// <param name="millisecondsTimeout">An integer that represents the interval to wait. If the value is `System.Threading.Timeout.Infinite`, that is, -1, the wait is infinite.</param>
  /// <param name="exitContext">`true` to exit the synchronization domain for the context before the wait (if in a synchronized context), and reacquire it afterward; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`toSignal` is `null`. -or- `toWaitOn` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The method is called on a thread in `System.Threading.ApartmentState.STA` state.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Threading.WaitHandle` cannot be signaled because it would exceed its maximum count.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <returns>`true` if both the signal and the wait completed successfully, or `false` if the signal completed but the wait timed out.</returns>
  public static bool SignalAndWait(WaitHandle toSignal, WaitHandle toWaitOn, int millisecondsTimeout, bool exitContext);

  /// <summary>Signals one `System.Threading.WaitHandle` and waits on another, specifying the time-out interval as a `System.TimeSpan` and specifying whether to exit the synchronization domain for the context before entering the wait.</summary>
  /// <param name="toSignal">The `System.Threading.WaitHandle` to signal.</param>
  /// <param name="toWaitOn">The `System.Threading.WaitHandle` to wait on.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the interval to wait. If the value is -1, the wait is infinite.</param>
  /// <param name="exitContext">`true` to exit the synchronization domain for the context before the wait (if in a synchronized context), and reacquire it afterward; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`toSignal` is `null`. -or- `toWaitOn` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The method was called on a thread in `System.Threading.ApartmentState.STA` state.</exception>
  /// <exception cref="T:System.InvalidOperationException">`toSignal` is a semaphore, and it already has a full count.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` evaluates to a negative number of milliseconds other than -1. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <returns>`true` if both the signal and the wait completed successfully, or `false` if the signal completed but the wait timed out.</returns>
  public static bool SignalAndWait(WaitHandle toSignal, WaitHandle toWaitOn, TimeSpan timeout, bool exitContext);

  /// <summary>Waits for all the elements in the specified array to receive a signal.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait. This array cannot contain multiple references to the same object.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array are `null`. -or- `waitHandles` is an array with no elements and the .NET Framework version is 2.0 or later.</exception>
  /// <exception cref="T:System.DuplicateWaitObjectException">The `waitHandles` array contains elements that are duplicates. Note: In the .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.ArgumentException`, instead.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits. -or- The current thread is in `System.Threading.ApartmentState.STA` state, and `waitHandles` contains more than one element.</exception>
  /// <exception cref="T:System.ApplicationException">`waitHandles` is an array with no elements and the .NET Framework version is 1.0 or 1.1.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait terminated because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` when every element in `waitHandles` has received a signal; otherwise the method never returns.</returns>
  public static bool WaitAll(WaitHandle[] waitHandles);

  /// <summary>Waits for all the elements in the specified array to receive a signal, using an `System.Int32` value to specify the time interval.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait. This array cannot contain multiple references to the same object (duplicates).</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array is `null`. -or- `waitHandles` is an array with no elements.</exception>
  /// <exception cref="T:System.DuplicateWaitObjectException">The `waitHandles` array contains elements that are duplicates. Note: In the .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.ArgumentException`, instead.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits. -or- The current thread is in `System.Threading.ApartmentState.STA` state, and `waitHandles` contains more than one element.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` when every element in `waitHandles` has received a signal; otherwise, `false`.</returns>
  public static bool WaitAll(WaitHandle[] waitHandles, int millisecondsTimeout);

  /// <summary>Waits for all the elements in the specified array to receive a signal, using an `System.Int32` value to specify the time interval and specifying whether to exit the synchronization domain before the wait.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait. This array cannot contain multiple references to the same object (duplicates).</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="exitContext">`true` to exit the synchronization domain for the context before the wait (if in a synchronized context), and reacquire it afterward; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array is `null`. -or- `waitHandles` is an array with no elements and the .NET Framework version is 2.0 or later.</exception>
  /// <exception cref="T:System.DuplicateWaitObjectException">The `waitHandles` array contains elements that are duplicates.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits. -or- The current thread is in `System.Threading.ApartmentState.STA` state, and `waitHandles` contains more than one element.</exception>
  /// <exception cref="T:System.ApplicationException">`waitHandles` is an array with no elements and the .NET Framework version is 1.0 or 1.1.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` when every element in `waitHandles` has received a signal; otherwise, `false`.</returns>
  public static bool WaitAll(WaitHandle[] waitHandles, int millisecondsTimeout, bool exitContext);

  /// <summary>Waits for all the elements in the specified array to receive a signal, using a `System.TimeSpan` value to specify the time interval.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait. This array cannot contain multiple references to the same object.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds, to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array is `null`. -or- `waitHandles` is an array with no elements.</exception>
  /// <exception cref="T:System.DuplicateWaitObjectException">The `waitHandles` array contains elements that are duplicates. Note: In the .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.ArgumentException`, instead.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits. -or- The current thread is in `System.Threading.ApartmentState.STA` state, and `waitHandles` contains more than one element.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait terminated because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` when every element in `waitHandles` has received a signal; otherwise, `false`.</returns>
  public static bool WaitAll(WaitHandle[] waitHandles, TimeSpan timeout);

  /// <summary>Waits for all the elements in the specified array to receive a signal, using a `System.TimeSpan` value to specify the time interval, and specifying whether to exit the synchronization domain before the wait.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait. This array cannot contain multiple references to the same object.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds, to wait indefinitely.</param>
  /// <param name="exitContext">`true` to exit the synchronization domain for the context before the wait (if in a synchronized context), and reacquire it afterward; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array is `null`. -or- `waitHandles` is an array with no elements and the .NET Framework version is 2.0 or later.</exception>
  /// <exception cref="T:System.DuplicateWaitObjectException">The `waitHandles` array contains elements that are duplicates.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits. -or- The `System.STAThreadAttribute` attribute is applied to the thread procedure for the current thread, and `waitHandles` contains more than one element.</exception>
  /// <exception cref="T:System.ApplicationException">`waitHandles` is an array with no elements and the .NET Framework version is 1.0 or 1.1.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait terminated because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` when every element in `waitHandles` has received a signal; otherwise `false`.</returns>
  public static bool WaitAll(WaitHandle[] waitHandles, TimeSpan timeout, bool exitContext);

  /// <summary>Waits for any of the elements in the specified array to receive a signal.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits.</exception>
  /// <exception cref="T:System.ApplicationException">`waitHandles` is an array with no elements, and the .NET Framework version is 1.0 or 1.1.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.ArgumentException">`waitHandles` is an array with no elements, and the .NET Framework version is 2.0 or later.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>The array index of the object that satisfied the wait.</returns>
  public static int WaitAny(WaitHandle[] waitHandles);

  /// <summary>Waits for any of the elements in the specified array to receive a signal, using a 32-bit signed integer to specify the time interval.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.ArgumentException">`waitHandles` is an array with no elements.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>The array index of the object that satisfied the wait, or `System.Threading.WaitHandle.WaitTimeout` if no object satisfied the wait and a time interval equivalent to `millisecondsTimeout` has passed.</returns>
  public static int WaitAny(WaitHandle[] waitHandles, int millisecondsTimeout);

  /// <summary>Waits for any of the elements in the specified array to receive a signal, using a 32-bit signed integer to specify the time interval, and specifying whether to exit the synchronization domain before the wait.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="exitContext">`true` to exit the synchronization domain for the context before the wait (if in a synchronized context), and reacquire it afterward; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits.</exception>
  /// <exception cref="T:System.ApplicationException">`waitHandles` is an array with no elements, and the .NET Framework version is 1.0 or 1.1.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.ArgumentException">`waitHandles` is an array with no elements, and the .NET Framework version is 2.0 or later.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>The array index of the object that satisfied the wait, or `System.Threading.WaitHandle.WaitTimeout` if no object satisfied the wait and a time interval equivalent to `millisecondsTimeout` has passed.</returns>
  public static int WaitAny(WaitHandle[] waitHandles, int millisecondsTimeout, bool exitContext);

  /// <summary>Waits for any of the elements in the specified array to receive a signal, using a `System.TimeSpan` to specify the time interval.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.ArgumentException">`waitHandles` is an array with no elements.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>The array index of the object that satisfied the wait, or `System.Threading.WaitHandle.WaitTimeout` if no object satisfied the wait and a time interval equivalent to `timeout` has passed.</returns>
  public static int WaitAny(WaitHandle[] waitHandles, TimeSpan timeout);

  /// <summary>Waits for any of the elements in the specified array to receive a signal, using a `System.TimeSpan` to specify the time interval and specifying whether to exit the synchronization domain before the wait.</summary>
  /// <param name="waitHandles">A `WaitHandle` array containing the objects for which the current instance will wait.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <param name="exitContext">`true` to exit the synchronization domain for the context before the wait (if in a synchronized context), and reacquire it afterward; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `waitHandles` parameter is `null`. -or- One or more of the objects in the `waitHandles` array is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The number of objects in `waitHandles` is greater than the system permits.</exception>
  /// <exception cref="T:System.ApplicationException">`waitHandles` is an array with no elements, and the .NET Framework version is 1.0 or 1.1.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.ArgumentException">`waitHandles` is an array with no elements, and the .NET Framework version is 2.0 or later.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `waitHandles` array contains a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>The array index of the object that satisfied the wait, or `System.Threading.WaitHandle.WaitTimeout` if no object satisfied the wait and a time interval equivalent to `timeout` has passed.</returns>
  public static int WaitAny(WaitHandle[] waitHandles, TimeSpan timeout, bool exitContext);

  /// <summary>Blocks the current thread until the current `System.Threading.WaitHandle` receives a signal.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` if the current instance receives a signal. If the current instance is never signaled, `System.Threading.WaitHandle.WaitOne` never returns.</returns>
  public bool WaitOne();

  /// <summary>Blocks the current thread until the current `System.Threading.WaitHandle` receives a signal, using a 32-bit signed integer to specify the time interval in milliseconds.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` if the current instance receives a signal; otherwise, `false`.</returns>
  public bool WaitOne(int millisecondsTimeout);

  /// <summary>Blocks the current thread until the current `System.Threading.WaitHandle` receives a signal, using a 32-bit signed integer to specify the time interval and specifying whether to exit the synchronization domain before the wait.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="exitContext">`true` to exit the synchronization domain for the context before the wait (if in a synchronized context), and reacquire it afterward; otherwise, `false`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` if the current instance receives a signal; otherwise, `false`.</returns>
  public bool WaitOne(int millisecondsTimeout, bool exitContext);

  /// <summary>Blocks the current thread until the current instance receives a signal, using a `System.TimeSpan` to specify the time interval.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` if the current instance receives a signal; otherwise, `false`.</returns>
  public bool WaitOne(TimeSpan timeout);

  /// <summary>Blocks the current thread until the current instance receives a signal, using a `System.TimeSpan` to specify the time interval and specifying whether to exit the synchronization domain before the wait.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <param name="exitContext">`true` to exit the synchronization domain for the context before the wait (if in a synchronized context), and reacquire it afterward; otherwise, `false`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Threading.AbandonedMutexException">The wait completed because a thread exited without releasing a mutex.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current instance is a transparent proxy for a `System.Threading.WaitHandle` in another application domain.</exception>
  /// <returns>`true` if the current instance receives a signal; otherwise, `false`.</returns>
  public bool WaitOne(TimeSpan timeout, bool exitContext);
}
