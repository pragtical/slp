using Microsoft.Win32.SafeHandles;

/// <summary>Provides a safe handle to a Windows thread or process access token. For more information, see Access Tokens.</summary>
public class SafeAccessTokenHandle : SafeHandle {

  /// <summary>Returns an invalid handle by instantiating a `Microsoft.Win32.SafeHandles.SafeAccessTokenHandle` object with `System.IntPtr.Zero`.</summary>
  /// <returns>Returns a `Microsoft.Win32.SafeHandles.SafeAccessTokenHandle` object.</returns>
  public static SafeAccessTokenHandle InvalidHandle { get; }

  /// <summary>Gets a value that indicates whether the handle is invalid.</summary>
  /// <returns>`true` if the handle is not valid; otherwise, `false`.</returns>
  public bool IsInvalid { get; }

  /// <summary>Creates a `Microsoft.Win32.SafeHandles.SafeAccessTokenHandle`.</summary>
  public SafeAccessTokenHandle();

  /// <summary>Initializes a new instance of the `Microsoft.Win32.SafeHandles.SafeAccessTokenHandle` class.</summary>
  /// <param name="handle">An `System.IntPtr` object that represents the pre-existing handle to use. Using `System.IntPtr.Zero` returns an invalid handle.</param>
  public SafeAccessTokenHandle(IntPtr handle);
}
