using System.Threading;

/// <summary>Provides Windows-specific extension methods for managing the access control list (ACL) security descriptors for `System.Threading.EventWaitHandle`, `System.Threading.Mutex`, and `System.Threading.Semaphore`.</summary>
public class ThreadingAclExtensions {

  /// <summary>Returns the security descriptors for the specified `handle`.</summary>
  /// <param name="handle">The event wait handle from which the security descriptors should be returned.</param>
  /// <returns>The security descriptors for the specified `handle`.</returns>
  public static EventWaitHandleSecurity GetAccessControl(EventWaitHandle handle);

  /// <summary>Returns the security descriptors for the specified `mutex`.</summary>
  /// <param name="mutex">The mutex from which the security descriptors should be returned.</param>
  /// <returns>The security descriptors for the specified `mutex`.</returns>
  public static MutexSecurity GetAccessControl(Mutex mutex);

  /// <summary>Returns the security descriptors for the specified `semaphore`.</summary>
  /// <param name="semaphore">The semaphore from which the security descriptors should be returned.</param>
  /// <returns>The security descriptors for the specified semaphore.</returns>
  public static SemaphoreSecurity GetAccessControl(Semaphore semaphore);

  /// <summary>Sets the security descriptors for the specified event wait handle.</summary>
  /// <param name="handle">The event wait handle onto which the `eventSecurity` will be applied.</param>
  /// <param name="eventSecurity">The security descriptors to apply to the specified `handle`.</param>
  /// <exception cref="T:System.ArgumentNullException">`eventSecurity` is `null`.</exception>
  public static void SetAccessControl(EventWaitHandle handle, EventWaitHandleSecurity eventSecurity);

  /// <summary>Sets the security descriptors for the specified mutex.</summary>
  /// <param name="mutex">The mutex onto which the `mutexSecurity` will be applied.</param>
  /// <param name="mutexSecurity">The security descriptors to apply to the specified `mutex`.</param>
  /// <exception cref="T:System.ArgumentNullException">`mutexSecurity` is `null`.</exception>
  public static void SetAccessControl(Mutex mutex, MutexSecurity mutexSecurity);

  /// <summary>Sets the security descriptors for the specified semaphore.</summary>
  /// <param name="semaphore">The semaphore onto which the `semaphoreSecurity` will be applied.</param>
  /// <param name="semaphoreSecurity">The security descriptors to apply to the specified `semaphore`.</param>
  /// <exception cref="T:System.ArgumentNullException">`semaphoreSecurity` is `null`.</exception>
  public static void SetAccessControl(Semaphore semaphore, SemaphoreSecurity semaphoreSecurity);
}
