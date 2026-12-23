using Microsoft.Win32.SafeHandles;

/// <summary>Represents a wrapper class for a file handle.</summary>
public class SafeFileHandle : SafeHandleZeroOrMinusOneIsInvalid {

  /// <summary>Gets a value that indicates whether the handle is invalid.</summary>
  /// <returns>`true` if the handle is not valid; otherwise, `false`.</returns>
  public bool IsInvalid { get; }

  /// <summary>Gets a value that determines if the handle is asynchronous or not.</summary>
  /// <returns>`true` if the handle is asynchronous; `false` otherwise.</returns>
  public bool IsAsync { get; }

  /// <summary>Access the `FileHandleType` property `SafeFileHandle.Type`.</summary>
  public FileHandleType Type { get; }

  /// <summary>Call `SafeFileHandle.CreateAnonymousPipe(readHandle, writeHandle, asyncRead, asyncWrite)`.</summary>
  public static void CreateAnonymousPipe(out SafeFileHandle readHandle, out SafeFileHandle writeHandle, bool asyncRead = false, bool asyncWrite = false);

  /// <summary>Creates a `Microsoft.Win32.SafeHandles.SafeFileHandle` around a file handle.</summary>
  public SafeFileHandle();

  /// <summary>Initializes a new instance of the `Microsoft.Win32.SafeHandles.SafeFileHandle` class.</summary>
  /// <param name="preexistingHandle">An `System.IntPtr` object that represents the pre-existing handle to use.</param>
  /// <param name="ownsHandle">`true` to reliably release the handle during the finalization phase; `false` to prevent reliable release (not recommended).</param>
  public SafeFileHandle(IntPtr preexistingHandle, bool ownsHandle);
}
