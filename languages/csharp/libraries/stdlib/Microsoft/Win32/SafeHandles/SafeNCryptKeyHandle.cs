using Microsoft.Win32.SafeHandles;

/// <summary>Provides a safe handle that represents a key (NCRYPT_KEY_HANDLE).</summary>
public class SafeNCryptKeyHandle : SafeNCryptHandle {

  /// <summary>Initializes a new instance of the `Microsoft.Win32.SafeHandles.SafeNCryptKeyHandle` class.</summary>
  public SafeNCryptKeyHandle();

  /// <summary>Instantiates a new instance of the `Microsoft.Win32.SafeHandles.SafeNCryptKeyHandle` class.</summary>
  /// <param name="handle">The pre-existing handle to use. Using `System.IntPtr.Zero` returns an invalid handle.</param>
  /// <param name="parentHandle">The parent handle of this `Microsoft.Win32.SafeHandles.SafeNCryptKeyHandle`.</param>
  /// <exception cref="T:System.ArgumentNullException">`parentHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`parentHandle` is closed. -or- `parentHandle` is invalid.</exception>
  public SafeNCryptKeyHandle(IntPtr handle, SafeHandle parentHandle);
}
