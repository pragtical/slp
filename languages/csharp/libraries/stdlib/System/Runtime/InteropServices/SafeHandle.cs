using System.Runtime.InteropServices;

/// <summary>Represents a wrapper class for operating system handles. This class must be inherited.</summary>
public class SafeHandle : CriticalFinalizerObject {

  /// <summary>Gets a value indicating whether the handle is closed.</summary>
  /// <returns>`true` if the handle is closed; otherwise, `false`.</returns>
  public bool IsClosed { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the handle value is invalid.</summary>
  /// <returns>`true` if the handle value is invalid; otherwise, `false`.</returns>
  public bool IsInvalid { get; }

  /// <summary>Marks the handle for releasing and freeing resources.</summary>
  public void Close();

  /// <summary>Manually increments the reference counter on `System.Runtime.InteropServices.SafeHandle` instances.</summary>
  /// <param name="success">`true` if the reference counter was successfully incremented; otherwise, `false`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The SafeHandle has been disposed.</exception>
  public void DangerousAddRef(ref bool success);

  /// <summary>Returns the value of the `System.Runtime.InteropServices.SafeHandle.handle` field.</summary>
  /// <returns>An `System.IntPtr` representing the value of the `System.Runtime.InteropServices.SafeHandle.handle` field. If the handle has been marked invalid with `System.Runtime.InteropServices.SafeHandle.SetHandleAsInvalid`, this method still returns the original handle value, which can be a stale value.</returns>
  public IntPtr DangerousGetHandle();

  /// <summary>Manually decrements the reference counter on a `System.Runtime.InteropServices.SafeHandle` instance.</summary>
  public void DangerousRelease();

  /// <summary>Releases all resources used by the `System.Runtime.InteropServices.SafeHandle` class.</summary>
  public void Dispose();

  /// <summary>Marks a handle as no longer used.</summary>
  public void SetHandleAsInvalid();
}
