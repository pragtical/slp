using Microsoft.Win32.SafeHandles;

/// <summary>Represents a wrapper class for a wait handle.</summary>
public class SafeWaitHandle : SafeHandleZeroOrMinusOneIsInvalid {

  /// <summary>Creates a `Microsoft.Win32.SafeHandles.SafeWaitHandle`.</summary>
  public SafeWaitHandle();

  /// <summary>Initializes a new instance of the `Microsoft.Win32.SafeHandles.SafeWaitHandle` class.</summary>
  /// <param name="existingHandle">An `System.IntPtr` object that represents the pre-existing handle to use.</param>
  /// <param name="ownsHandle">`true` to reliably release the handle during the finalization phase; `false` to prevent reliable release (not recommended).</param>
  public SafeWaitHandle(IntPtr existingHandle, bool ownsHandle);
}
