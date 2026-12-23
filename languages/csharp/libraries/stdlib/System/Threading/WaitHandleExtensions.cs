using System.Threading;

/// <summary>Provides convenience methods to for working with a safe handle for a wait handle.</summary>
public class WaitHandleExtensions {

  /// <summary>Gets the safe handle for a native operating system wait handle.</summary>
  /// <param name="waitHandle">A native operating system handle.</param>
  /// <exception cref="T:System.ArgumentNullException">`waitHandle` is `null`.</exception>
  /// <returns>The safe wait handle that wraps the native operating system wait handle.</returns>
  public static SafeWaitHandle GetSafeWaitHandle(WaitHandle waitHandle);

  /// <summary>Sets a safe handle for a native operating system wait handle.</summary>
  /// <param name="waitHandle">A wait handle that encapsulates an operating system-specific object that waits for exclusive access to a shared resource.</param>
  /// <param name="value">The safe handle to wrap the operating system handle.</param>
  /// <exception cref="T:System.ArgumentNullException">`waitHandle` is `null`.</exception>
  public static void SetSafeWaitHandle(WaitHandle waitHandle, SafeWaitHandle value);
}
