using System.Runtime.InteropServices;

/// <summary>Provides APIs for managing native libraries.</summary>
public class NativeLibrary {

  /// <summary>Frees a loaded library with the specified OS handle, or takes no action if the input handle is `System.IntPtr.Zero`.</summary>
  /// <param name="handle">The native library OS handle to be freed.</param>
  public static void Free(IntPtr handle);

  /// <summary>Get a handle that can be used with `System.Runtime.InteropServices.NativeLibrary.GetExport(System.IntPtr,System.String)` or `System.Runtime.InteropServices.NativeLibrary.TryGetExport(System.IntPtr,System.String,System.IntPtr@)` to resolve exports from the entry point module.</summary>
  /// <returns>The handle that can be used to resolve exports from the entry point module.</returns>
  public static IntPtr GetMainProgramHandle();

  /// <summary>Gets the address of an exported symbol.</summary>
  /// <param name="handle">The native library OS handle.</param>
  /// <param name="name">The name of the exported symbol.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `System.IntPtr.Zero` or `name` is `null`.</exception>
  /// <exception cref="T:System.EntryPointNotFoundException">The symbol is not found.</exception>
  /// <returns>The address of the symbol.</returns>
  public static IntPtr GetExport(IntPtr handle, string name);

  /// <summary>Provides a simple API for loading a native library that wraps the OS loader and uses default flags.</summary>
  /// <param name="libraryPath">The name of the native library to be loaded.</param>
  /// <exception cref="T:System.ArgumentNullException">`libraryPath` is `null`.</exception>
  /// <exception cref="T:System.DllNotFoundException">The library can't be found.</exception>
  /// <exception cref="T:System.BadImageFormatException">The library is not valid.</exception>
  /// <returns>The OS handle for the loaded native library.</returns>
  public static IntPtr Load(string libraryPath);

  /// <summary>Provides a high-level API for loading a native library.</summary>
  /// <param name="libraryName">The name of the native library to be loaded.</param>
  /// <param name="assembly">The assembly loading the native library.</param>
  /// <param name="searchPath">The search path.</param>
  /// <exception cref="T:System.ArgumentNullException">`libraryName` or `assembly` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`assembly` is not a `RuntimeAssembly`.</exception>
  /// <exception cref="T:System.DllNotFoundException">The library can't be found.</exception>
  /// <exception cref="T:System.BadImageFormatException">The library is not valid.</exception>
  /// <returns>The OS handle for the loaded library.</returns>
  public static IntPtr Load(string libraryName, Assembly assembly, Nullable<DllImportSearchPath> searchPath);

  /// <summary>Sets a callback for resolving native library imports from an assembly.</summary>
  /// <param name="assembly">The assembly for which the resolver is registered.</param>
  /// <param name="resolver">The resolver callback to register.</param>
  /// <exception cref="T:System.ArgumentNullException">`assembly` or `resolver` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A resolver is already set for this assembly.</exception>
  public static void SetDllImportResolver(Assembly assembly, DllImportResolver resolver);

  /// <summary>Gets the address of an exported symbol and returns a value that indicates whether the method call succeeded.</summary>
  /// <param name="handle">The native library OS handle.</param>
  /// <param name="name">The name of the exported symbol.</param>
  /// <param name="address">When the method returns, contains the symbol address, if it exists.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `System.IntPtr.Zero` or `name` is `null`.</exception>
  /// <returns>`true` if the address of the exported symbol was found successfully; otherwise, `false`.</returns>
  public static bool TryGetExport(IntPtr handle, string name, out IntPtr address);

  /// <summary>Provides a simple API for loading a native library and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="libraryPath">The name of the native library to be loaded.</param>
  /// <param name="handle">When the method returns, the OS handle of the loaded native library.</param>
  /// <exception cref="T:System.ArgumentNullException">`libraryPath` is `null`.</exception>
  /// <returns>`true` if the native library was loaded successfully; otherwise, `false`.</returns>
  public static bool TryLoad(string libraryPath, out IntPtr handle);

  /// <summary>Provides a high-level API that loads a native library and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="libraryName">The name of the native library to be loaded.</param>
  /// <param name="assembly">The assembly loading the native library.</param>
  /// <param name="searchPath">The search path.</param>
  /// <param name="handle">When the method returns, the OS handle of the loaded native library.</param>
  /// <exception cref="T:System.ArgumentNullException">`libraryName` or `assembly` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`assembly` is not a `RuntimeAssembly`.</exception>
  /// <returns>`true` if the native library was loaded successfully; otherwise, `false`.</returns>
  public static bool TryLoad(string libraryName, Assembly assembly, Nullable<DllImportSearchPath> searchPath, out IntPtr handle);
}
