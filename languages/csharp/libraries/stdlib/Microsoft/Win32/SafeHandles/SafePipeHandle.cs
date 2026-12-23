using Microsoft.Win32.SafeHandles;

/// <summary>Represents a wrapper class for a pipe handle.</summary>
public class SafePipeHandle : SafeHandleZeroOrMinusOneIsInvalid {

  /// <summary>Gets a value that indicates whether the handle is invalid.</summary>
  /// <returns>`true` if the handle is not valid; otherwise, `false`.</returns>
  public bool IsInvalid { get; }

  /// <summary>Creates a `Microsoft.Win32.SafeHandles.SafePipeHandle`.</summary>
  public SafePipeHandle();

  /// <summary>Initializes a new instance of the `Microsoft.Win32.SafeHandles.SafePipeHandle` class.</summary>
  /// <param name="preexistingHandle">An `System.IntPtr` object that represents the pre-existing handle to use.</param>
  /// <param name="ownsHandle">`true` to reliably release the handle during the finalization phase; `false` to prevent reliable release (not recommended).</param>
  public SafePipeHandle(IntPtr preexistingHandle, bool ownsHandle);
}
