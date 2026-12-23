using System.Runtime.InteropServices;

/// <summary>Provides a delegate used to resolve native libraries via callback.</summary>
/// <param name="libraryName">The native library to resolve.</param>
/// <param name="assembly">The assembly requesting the resolution.</param>
/// <param name="searchPath">The `System.Runtime.InteropServices.DefaultDllImportSearchPathsAttribute` on the PInvoke, if any. Otherwise, the `System.Runtime.InteropServices.DefaultDllImportSearchPathsAttribute` on the assembly, if any. Otherwise `null`.</param>
/// <returns>The handle for the loaded native library on success, or `System.IntPtr.Zero` on failure.</returns>
public class DllImportResolver : MulticastDelegate {

  /// <summary>Call `new DllImportResolver(object, method)`.</summary>
  public DllImportResolver(object object, IntPtr method);

  /// <summary>Call `Invoke(libraryName, assembly, searchPath)` to obtain a `IntPtr` value.</summary>
  public IntPtr Invoke(string libraryName, Assembly assembly, Nullable<DllImportSearchPath> searchPath);

  /// <summary>Call `BeginInvoke(libraryName, assembly, searchPath, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(string libraryName, Assembly assembly, Nullable<DllImportSearchPath> searchPath, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `IntPtr` value.</summary>
  public IntPtr EndInvoke(IAsyncResult result);
}
