using Microsoft.Win32.SafeHandles;

/// <summary>Represents a safe handle to the Windows registry.</summary>
public class SafeRegistryHandle : SafeHandleZeroOrMinusOneIsInvalid {

  /// <summary>Creates a `Microsoft.Win32.SafeHandles.SafeRegistryHandle`.</summary>
  public SafeRegistryHandle();

  /// <summary>Initializes a new instance of the `Microsoft.Win32.SafeHandles.SafeRegistryHandle` class.</summary>
  /// <param name="preexistingHandle">An object that represents the pre-existing handle to use.</param>
  /// <param name="ownsHandle">`true` to reliably release the handle during the finalization phase; `false` to prevent reliable release.</param>
  public SafeRegistryHandle(IntPtr preexistingHandle, bool ownsHandle);
}
