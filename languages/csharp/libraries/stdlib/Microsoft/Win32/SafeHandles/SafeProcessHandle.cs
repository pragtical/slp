using Microsoft.Win32.SafeHandles;

/// <summary>Provides a managed wrapper for a process handle.</summary>
public class SafeProcessHandle : SafeHandleZeroOrMinusOneIsInvalid {

  /// <summary>Access the `int` property `SafeProcessHandle.ProcessId`.</summary>
  public int ProcessId { get; }

  /// <summary>Creates a `Microsoft.Win32.SafeHandles.SafeProcessHandle`.</summary>
  public SafeProcessHandle();

  /// <summary>Initializes a new instance of the `Microsoft.Win32.SafeHandles.SafeProcessHandle` class from the specified handle, indicating whether to release the handle during the finalization phase.</summary>
  /// <param name="existingHandle">The handle to be wrapped.</param>
  /// <param name="ownsHandle">`true` to reliably let `Microsoft.Win32.SafeHandles.SafeProcessHandle` release the handle during the finalization phase; otherwise, `false`.</param>
  public SafeProcessHandle(IntPtr existingHandle, bool ownsHandle);

  /// <summary>Call `Kill()`.</summary>
  public void Kill();

  /// <summary>Call `Resume()`.</summary>
  public void Resume();

  /// <summary>Call `Signal(signal)` to obtain a `bool` value.</summary>
  public bool Signal(PosixSignal signal);

  /// <summary>Call `SafeProcessHandle.Open(processId)` to obtain a `SafeProcessHandle` value.</summary>
  public static SafeProcessHandle Open(int processId);

  /// <summary>Call `SafeProcessHandle.TryOpen(processId, processHandle)` to obtain a `bool` value.</summary>
  public static bool TryOpen(int processId, out SafeProcessHandle processHandle);

  /// <summary>Call `SafeProcessHandle.Start(startInfo)` to obtain a `SafeProcessHandle` value.</summary>
  public static SafeProcessHandle Start(ProcessStartInfo startInfo);

  /// <summary>Call `TryWaitForExit(timeout, exitStatus)` to obtain a `bool` value.</summary>
  public bool TryWaitForExit(TimeSpan timeout, out ProcessExitStatus exitStatus);

  /// <summary>Call `WaitForExit()` to obtain a `ProcessExitStatus` value.</summary>
  public ProcessExitStatus WaitForExit();

  /// <summary>Call `WaitForExitAsync(cancellationToken)` to obtain a `Task&lt;ProcessExitStatus&gt;` value.</summary>
  public Task<ProcessExitStatus> WaitForExitAsync(CancellationToken cancellationToken = default);

  /// <summary>Call `WaitForExitOrKillOnCancellationAsync(cancellationToken)` to obtain a `Task&lt;ProcessExitStatus&gt;` value.</summary>
  public Task<ProcessExitStatus> WaitForExitOrKillOnCancellationAsync(CancellationToken cancellationToken);

  /// <summary>Call `WaitForExitOrKillOnTimeout(timeout)` to obtain a `ProcessExitStatus` value.</summary>
  public ProcessExitStatus WaitForExitOrKillOnTimeout(TimeSpan timeout);
}
