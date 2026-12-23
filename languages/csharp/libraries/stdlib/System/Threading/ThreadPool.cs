using System.Threading;

/// <summary>Provides a pool of threads that can be used to execute tasks, post work items, process asynchronous I/O, wait on behalf of other threads, and process timers.</summary>
public class ThreadPool {

  /// <summary>Gets the number of work items that have been processed so far.</summary>
  /// <returns>The number of work items that have been processed so far.</returns>
  public static long CompletedWorkItemCount { get; }

  /// <summary>Gets the number of work items that are currently queued to be processed.</summary>
  /// <returns>The number of work items that are currently queued to be processed.</returns>
  public static long PendingWorkItemCount { get; }

  /// <summary>Gets the number of thread pool threads that currently exist.</summary>
  /// <returns>The number of thread pool threads that currently exist.</returns>
  public static int ThreadCount { get; }

  /// <summary>Binds an operating system handle to the `System.Threading.ThreadPool`.</summary>
  /// <param name="osHandle">An `System.IntPtr` that holds the handle. The handle must have been opened for overlapped I/O on the unmanaged side.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>`true` if the handle is bound; otherwise, `false`.</returns>
  public static bool BindHandle(IntPtr osHandle);

  /// <summary>Binds an operating system handle to the `System.Threading.ThreadPool`.</summary>
  /// <param name="osHandle">A `System.Runtime.InteropServices.SafeHandle` that holds the operating system handle. The handle must have been opened for overlapped I/O on the unmanaged side.</param>
  /// <exception cref="T:System.ArgumentNullException">`osHandle` is `null`.</exception>
  /// <returns>`true` if the handle is bound; otherwise, `false`.</returns>
  public static bool BindHandle(SafeHandle osHandle);

  /// <summary>Retrieves the difference between the maximum number of thread pool threads returned by the `System.Threading.ThreadPool.GetMaxThreads(System.Int32@,System.Int32@)` method, and the number currently active.</summary>
  /// <param name="workerThreads">The number of available worker threads.</param>
  /// <param name="completionPortThreads">The number of available asynchronous I/O threads.</param>
  public static void GetAvailableThreads(out int workerThreads, out int completionPortThreads);

  /// <summary>Retrieves the number of requests to the thread pool that can be active concurrently. All requests above that number remain queued until thread pool threads become available.</summary>
  /// <param name="workerThreads">The maximum number of worker threads in the thread pool.</param>
  /// <param name="completionPortThreads">The maximum number of asynchronous I/O threads in the thread pool.</param>
  public static void GetMaxThreads(out int workerThreads, out int completionPortThreads);

  /// <summary>Retrieves the minimum number of threads the thread pool creates on demand, as new requests are made, before switching to an algorithm for managing thread creation and destruction.</summary>
  /// <param name="workerThreads">When this method returns, contains the minimum number of worker threads that the thread pool creates on demand.</param>
  /// <param name="completionPortThreads">When this method returns, contains the minimum number of asynchronous I/O threads that the thread pool creates on demand.</param>
  public static void GetMinThreads(out int workerThreads, out int completionPortThreads);

  /// <summary>Queues a method for execution. The method executes when a thread pool thread becomes available.</summary>
  /// <param name="callBack">A `System.Threading.WaitCallback` that represents the method to be executed.</param>
  /// <exception cref="T:System.ArgumentNullException">`callBack` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The common language runtime (CLR) is hosted, and the host does not support this action.</exception>
  /// <returns>`true` if the method is successfully queued; `System.NotSupportedException` is thrown if the work item could not be queued.</returns>
  public static bool QueueUserWorkItem(WaitCallback callBack);

  /// <summary>Queues a method for execution, and specifies an object containing data to be used by the method. The method executes when a thread pool thread becomes available.</summary>
  /// <param name="callBack">A `System.Threading.WaitCallback` representing the method to execute.</param>
  /// <param name="state">An object containing data to be used by the method.</param>
  /// <exception cref="T:System.NotSupportedException">The common language runtime (CLR) is hosted, and the host does not support this action.</exception>
  /// <exception cref="T:System.ArgumentNullException">`callBack` is `null`.</exception>
  /// <returns>`true` if the method is successfully queued; `System.NotSupportedException` is thrown if the work item could not be queued.</returns>
  public static bool QueueUserWorkItem(WaitCallback callBack, object state);

  /// <summary>Queues a method specified by an `System.Action` delegate for execution, and provides data to be used by the method. The method executes when a thread pool thread becomes available.</summary>
  /// <param name="callBack">An `System.Action` representing the method to execute.</param>
  /// <param name="state">An object containing data to be used by the method.</param>
  /// <param name="preferLocal">`true` to prefer queueing the work item in a queue close to the current thread; `false` to prefer queueing the work item to the thread pool's shared queue.</param>
  /// <returns>`true` if the method is successfully queued; `System.NotSupportedException` is thrown if the work item could not be queued.</returns>
  public static bool QueueUserWorkItem<TState>(Action<TState> callBack, TState state, bool preferLocal);

  /// <summary>Registers a delegate to wait for a `System.Threading.WaitHandle`, specifying a 32-bit signed integer for the time-out in milliseconds.</summary>
  /// <param name="waitObject">The `System.Threading.WaitHandle` to register. Use a `System.Threading.WaitHandle` other than `System.Threading.Mutex`.</param>
  /// <param name="callBack">The `System.Threading.WaitOrTimerCallback` delegate to call when the `waitObject` parameter is signaled.</param>
  /// <param name="state">The object that is passed to the delegate.</param>
  /// <param name="millisecondsTimeOutInterval">The time-out in milliseconds. If the `millisecondsTimeOutInterval` parameter is 0 (zero), the function tests the object's state and returns immediately. If `millisecondsTimeOutInterval` is -1, the function's time-out interval never elapses.</param>
  /// <param name="executeOnlyOnce">`true` to indicate that the thread will no longer wait on the `waitObject` parameter after the delegate has been called; `false` to indicate that the timer is reset every time the wait operation completes until the wait is unregistered.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `millisecondsTimeOutInterval` parameter is less than -1.</exception>
  /// <returns>The `System.Threading.RegisteredWaitHandle` that encapsulates the native handle.</returns>
  public static RegisteredWaitHandle RegisterWaitForSingleObject(WaitHandle waitObject, WaitOrTimerCallback callBack, object state, int millisecondsTimeOutInterval, bool executeOnlyOnce);

  /// <summary>Registers a delegate to wait for a `System.Threading.WaitHandle`, specifying a 64-bit signed integer for the time-out in milliseconds.</summary>
  /// <param name="waitObject">The `System.Threading.WaitHandle` to register. Use a `System.Threading.WaitHandle` other than `System.Threading.Mutex`.</param>
  /// <param name="callBack">The `System.Threading.WaitOrTimerCallback` delegate to call when the `waitObject` parameter is signaled.</param>
  /// <param name="state">The object passed to the delegate.</param>
  /// <param name="millisecondsTimeOutInterval">The time-out in milliseconds. If the `millisecondsTimeOutInterval` parameter is 0 (zero), the function tests the object's state and returns immediately. If `millisecondsTimeOutInterval` is -1, the function's time-out interval never elapses.</param>
  /// <param name="executeOnlyOnce">`true` to indicate that the thread will no longer wait on the `waitObject` parameter after the delegate has been called; `false` to indicate that the timer is reset every time the wait operation completes until the wait is unregistered.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `millisecondsTimeOutInterval` parameter is less than -1.</exception>
  /// <returns>The `System.Threading.RegisteredWaitHandle` that encapsulates the native handle.</returns>
  public static RegisteredWaitHandle RegisterWaitForSingleObject(WaitHandle waitObject, WaitOrTimerCallback callBack, object state, long millisecondsTimeOutInterval, bool executeOnlyOnce);

  /// <summary>Registers a delegate to wait for a `System.Threading.WaitHandle`, specifying a `System.TimeSpan` value for the time-out.</summary>
  /// <param name="waitObject">The `System.Threading.WaitHandle` to register. Use a `System.Threading.WaitHandle` other than `System.Threading.Mutex`.</param>
  /// <param name="callBack">The `System.Threading.WaitOrTimerCallback` delegate to call when the `waitObject` parameter is signaled.</param>
  /// <param name="state">The object passed to the delegate.</param>
  /// <param name="timeout">The time-out represented by a `System.TimeSpan`. If `timeout` is 0 (zero), the function tests the object's state and returns immediately. If `timeout` is -1, the function's time-out interval never elapses.</param>
  /// <param name="executeOnlyOnce">`true` to indicate that the thread will no longer wait on the `waitObject` parameter after the delegate has been called; `false` to indicate that the timer is reset every time the wait operation completes until the wait is unregistered.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `timeout` parameter is less than -1.</exception>
  /// <exception cref="T:System.NotSupportedException">The `timeout` parameter is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>The `System.Threading.RegisteredWaitHandle` that encapsulates the native handle.</returns>
  public static RegisteredWaitHandle RegisterWaitForSingleObject(WaitHandle waitObject, WaitOrTimerCallback callBack, object state, TimeSpan timeout, bool executeOnlyOnce);

  /// <summary>Registers a delegate to wait for a `System.Threading.WaitHandle`, specifying a 32-bit unsigned integer for the time-out in milliseconds.</summary>
  /// <param name="waitObject">The `System.Threading.WaitHandle` to register. Use a `System.Threading.WaitHandle` other than `System.Threading.Mutex`.</param>
  /// <param name="callBack">The `System.Threading.WaitOrTimerCallback` delegate to call when the `waitObject` parameter is signaled.</param>
  /// <param name="state">The object passed to the delegate.</param>
  /// <param name="millisecondsTimeOutInterval">The time-out in milliseconds. If the `millisecondsTimeOutInterval` parameter is 0 (zero), the function tests the object's state and returns immediately. If `millisecondsTimeOutInterval` is -1, the function's time-out interval never elapses.</param>
  /// <param name="executeOnlyOnce">`true` to indicate that the thread will no longer wait on the `waitObject` parameter after the delegate has been called; `false` to indicate that the timer is reset every time the wait operation completes until the wait is unregistered.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `millisecondsTimeOutInterval` parameter is less than -1.</exception>
  /// <returns>The `System.Threading.RegisteredWaitHandle` that can be used to cancel the registered wait operation.</returns>
  public static RegisteredWaitHandle RegisterWaitForSingleObject(WaitHandle waitObject, WaitOrTimerCallback callBack, object state, uint millisecondsTimeOutInterval, bool executeOnlyOnce);

  /// <summary>Sets the number of requests to the thread pool that can be active concurrently. All requests above that number remain queued until thread pool threads become available.</summary>
  /// <param name="workerThreads">The maximum number of worker threads in the thread pool.</param>
  /// <param name="completionPortThreads">The maximum number of asynchronous I/O threads in the thread pool.</param>
  /// <returns>`true` if the change is successful; otherwise, `false`.</returns>
  public static bool SetMaxThreads(int workerThreads, int completionPortThreads);

  /// <summary>Sets the minimum number of threads the thread pool creates on demand, as new requests are made, before switching to an algorithm for managing thread creation and destruction.</summary>
  /// <param name="workerThreads">The minimum number of worker threads that the thread pool creates on demand.</param>
  /// <param name="completionPortThreads">The minimum number of asynchronous I/O threads that the thread pool creates on demand.</param>
  /// <returns>`true` if the change is successful; otherwise, `false`.</returns>
  public static bool SetMinThreads(int workerThreads, int completionPortThreads);

  /// <summary>Queues an overlapped I/O operation for execution.</summary>
  /// <param name="overlapped">The `System.Threading.NativeOverlapped` structure to queue.</param>
  /// <returns>`true` if the operation was successfully queued to an I/O completion port; otherwise, `false`.</returns>
  public static bool UnsafeQueueNativeOverlapped(NativeOverlapped* overlapped);

  /// <summary>Queues the specified work item object to the thread pool.</summary>
  /// <param name="callBack">The work item to invoke when a thread in the thread pool picks up the work item.</param>
  /// <param name="preferLocal">`true` to prefer queueing the work item in a queue close to the current thread; `false` to prefer queueing the work item to the thread pool's shared queue.</param>
  /// <exception cref="T:System.ArgumentNullException">`callBack` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The work item is a `System.Threading.Tasks.Task`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The work item could not be queued.</exception>
  /// <returns>`true` if the method succeeds; `System.OutOfMemoryException` is thrown if the work item could not be queued.</returns>
  public static bool UnsafeQueueUserWorkItem(IThreadPoolWorkItem callBack, bool preferLocal);

  /// <summary>Queues the specified delegate to the thread pool, but does not propagate the calling stack to the worker thread.</summary>
  /// <param name="callBack">A `System.Threading.WaitCallback` that represents the delegate to invoke when a thread in the thread pool picks up the work item.</param>
  /// <param name="state">The object that is passed to the delegate when serviced from the thread pool.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ApplicationException">An out-of-memory condition was encountered.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The work item could not be queued.</exception>
  /// <exception cref="T:System.ArgumentNullException">`callBack` is `null`.</exception>
  /// <returns>`true` if the method succeeds; `System.OutOfMemoryException` is thrown if the work item could not be queued.</returns>
  public static bool UnsafeQueueUserWorkItem(WaitCallback callBack, object state);

  /// <summary>Queues a method specified by an `System.Action` delegate for execution, and specifies an object containing data to be used by the method. The method executes when a thread pool thread becomes available.</summary>
  /// <param name="callBack">A delegate representing the method to execute.</param>
  /// <param name="state">An object containing data to be used by the method.</param>
  /// <param name="preferLocal">`true` to prefer queueing the work item in a queue close to the current thread; `false` to prefer queueing the work item to the thread pool's shared queue.</param>
  /// <exception cref="T:System.ArgumentNullException">`callBack` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The work item could not be queued.</exception>
  /// <returns>`true` if the method is successfully queued; `System.NotSupportedException` is thrown if the work item could not be queued.</returns>
  public static bool UnsafeQueueUserWorkItem<TState>(Action<TState> callBack, TState state, bool preferLocal);

  /// <summary>Registers a delegate to wait for a `System.Threading.WaitHandle`, using a 32-bit signed integer for the time-out in milliseconds. This method does not propagate the calling stack to the worker thread.</summary>
  /// <param name="waitObject">The `System.Threading.WaitHandle` to register. Use a `System.Threading.WaitHandle` other than `System.Threading.Mutex`.</param>
  /// <param name="callBack">The delegate to call when the `waitObject` parameter is signaled.</param>
  /// <param name="state">The object that is passed to the delegate.</param>
  /// <param name="millisecondsTimeOutInterval">The time-out in milliseconds. If the `millisecondsTimeOutInterval` parameter is 0 (zero), the function tests the object's state and returns immediately. If `millisecondsTimeOutInterval` is -1, the function's time-out interval never elapses.</param>
  /// <param name="executeOnlyOnce">`true` to indicate that the thread will no longer wait on the `waitObject` parameter after the delegate has been called; `false` to indicate that the timer is reset every time the wait operation completes until the wait is unregistered.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `millisecondsTimeOutInterval` parameter is less than -1.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The `System.Threading.RegisteredWaitHandle` object that can be used to cancel the registered wait operation.</returns>
  public static RegisteredWaitHandle UnsafeRegisterWaitForSingleObject(WaitHandle waitObject, WaitOrTimerCallback callBack, object state, int millisecondsTimeOutInterval, bool executeOnlyOnce);

  /// <summary>Registers a delegate to wait for a `System.Threading.WaitHandle`, specifying a 64-bit signed integer for the time-out in milliseconds. This method does not propagate the calling stack to the worker thread.</summary>
  /// <param name="waitObject">The `System.Threading.WaitHandle` to register. Use a `System.Threading.WaitHandle` other than `System.Threading.Mutex`.</param>
  /// <param name="callBack">The delegate to call when the `waitObject` parameter is signaled.</param>
  /// <param name="state">The object that is passed to the delegate.</param>
  /// <param name="millisecondsTimeOutInterval">The time-out in milliseconds. If the `millisecondsTimeOutInterval` parameter is 0 (zero), the function tests the object's state and returns immediately. If `millisecondsTimeOutInterval` is -1, the function's time-out interval never elapses.</param>
  /// <param name="executeOnlyOnce">`true` to indicate that the thread will no longer wait on the `waitObject` parameter after the delegate has been called; `false` to indicate that the timer is reset every time the wait operation completes until the wait is unregistered.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `millisecondsTimeOutInterval` parameter is less than -1.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The `System.Threading.RegisteredWaitHandle` object that can be used to cancel the registered wait operation.</returns>
  public static RegisteredWaitHandle UnsafeRegisterWaitForSingleObject(WaitHandle waitObject, WaitOrTimerCallback callBack, object state, long millisecondsTimeOutInterval, bool executeOnlyOnce);

  /// <summary>Registers a delegate to wait for a `System.Threading.WaitHandle`, specifying a `System.TimeSpan` value for the time-out. This method does not propagate the calling stack to the worker thread.</summary>
  /// <param name="waitObject">The `System.Threading.WaitHandle` to register. Use a `System.Threading.WaitHandle` other than `System.Threading.Mutex`.</param>
  /// <param name="callBack">The delegate to call when the `waitObject` parameter is signaled.</param>
  /// <param name="state">The object that is passed to the delegate.</param>
  /// <param name="timeout">The time-out represented by a `System.TimeSpan`. If `timeout` is 0 (zero), the function tests the object's state and returns immediately. If `timeout` is -1, the function's time-out interval never elapses.</param>
  /// <param name="executeOnlyOnce">`true` to indicate that the thread will no longer wait on the `waitObject` parameter after the delegate has been called; `false` to indicate that the timer is reset every time the wait operation completes until the wait is unregistered.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `timeout` parameter is less than -1.</exception>
  /// <exception cref="T:System.NotSupportedException">The `timeout` parameter is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The `System.Threading.RegisteredWaitHandle` object that can be used to cancel the registered wait operation.</returns>
  public static RegisteredWaitHandle UnsafeRegisterWaitForSingleObject(WaitHandle waitObject, WaitOrTimerCallback callBack, object state, TimeSpan timeout, bool executeOnlyOnce);

  /// <summary>Registers a delegate to wait for a `System.Threading.WaitHandle`, specifying a 32-bit unsigned integer for the time-out in milliseconds. This method does not propagate the calling stack to the worker thread.</summary>
  /// <param name="waitObject">The `System.Threading.WaitHandle` to register. Use a `System.Threading.WaitHandle` other than `System.Threading.Mutex`.</param>
  /// <param name="callBack">The delegate to call when the `waitObject` parameter is signaled.</param>
  /// <param name="state">The object that is passed to the delegate.</param>
  /// <param name="millisecondsTimeOutInterval">The time-out in milliseconds. If the `millisecondsTimeOutInterval` parameter is 0 (zero), the function tests the object's state and returns immediately. If `millisecondsTimeOutInterval` is -1, the function's time-out interval never elapses.</param>
  /// <param name="executeOnlyOnce">`true` to indicate that the thread will no longer wait on the `waitObject` parameter after the delegate has been called; `false` to indicate that the timer is reset every time the wait operation completes until the wait is unregistered.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The `System.Threading.RegisteredWaitHandle` object that can be used to cancel the registered wait operation.</returns>
  public static RegisteredWaitHandle UnsafeRegisterWaitForSingleObject(WaitHandle waitObject, WaitOrTimerCallback callBack, object state, uint millisecondsTimeOutInterval, bool executeOnlyOnce);
}
