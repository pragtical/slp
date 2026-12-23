using System.Runtime.InteropServices;

/// <summary>Provides a collection of `static` methods that return information about the common language runtime environment.</summary>
public class RuntimeEnvironment {

  /// <summary>Gets the path to the system configuration file.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>The path to the system configuration file.</returns>
  public static string SystemConfigurationFile { get; }

  /// <summary>Tests whether the specified assembly is loaded in the global assembly cache.</summary>
  /// <param name="a">The assembly to test.</param>
  /// <returns>`true` if the assembly is loaded in the global assembly cache; otherwise, `false`.</returns>
  public static bool FromGlobalAccessCache(Assembly a);

  /// <summary>Returns the directory where the common language runtime is installed.</summary>
  /// <returns>A string that contains the path to the directory where the common language runtime is installed.</returns>
  public static string GetRuntimeDirectory();

  /// <summary>Returns the specified interface on the specified class.</summary>
  /// <param name="clsid">The identifier for the desired class.</param>
  /// <param name="riid">The identifier for the desired interface.</param>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">IUnknown::QueryInterface failure.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>An unmanaged pointer to the requested interface.</returns>
  public static IntPtr GetRuntimeInterfaceAsIntPtr(Guid clsid, Guid riid);

  /// <summary>Returns an instance of a type that represents a COM object by a pointer to its `IUnknown` interface.</summary>
  /// <param name="clsid">The identifier for the desired class.</param>
  /// <param name="riid">The identifier for the desired interface.</param>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">IUnknown::QueryInterface failure.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>An object that represents the specified unmanaged COM object.</returns>
  public static object GetRuntimeInterfaceAsObject(Guid clsid, Guid riid);

  /// <summary>Gets the version number of the common language runtime that's running the current process.</summary>
  /// <returns>A string containing the version number of the common language runtime.</returns>
  public static string GetSystemVersion();
}
