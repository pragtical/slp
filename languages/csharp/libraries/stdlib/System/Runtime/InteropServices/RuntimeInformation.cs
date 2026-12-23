using System.Runtime.InteropServices;

/// <summary>Provides information about the .NET runtime installation.</summary>
public class RuntimeInformation {

  /// <summary>Gets the name of the .NET installation on which an app is running.</summary>
  /// <returns>The name of the .NET installation on which the app is running.</returns>
  public static string FrameworkDescription { get; }

  /// <summary>Gets the platform architecture on which the current app is running.</summary>
  /// <returns>The platform architecture on which the current app is running.</returns>
  public static Architecture OSArchitecture { get; }

  /// <summary>Gets a string that describes the operating system on which the app is running.</summary>
  /// <returns>An opaque string that describes the operating system on which the app is running.</returns>
  public static string OSDescription { get; }

  /// <summary>Gets the process architecture of the currently running app.</summary>
  /// <returns>The process architecture of the currently running app.</returns>
  public static Architecture ProcessArchitecture { get; }

  /// <summary>Gets the platform for which the runtime was built (or on which an app is running).</summary>
  /// <returns>An opaque string that identifies the platform for which the runtime was built (or on which an app is running).</returns>
  public static string RuntimeIdentifier { get; }

  /// <summary>Indicates whether the current application is running on the specified platform.</summary>
  /// <param name="osPlatform">A platform.</param>
  /// <returns>`true` if the current app is running on the specified platform; otherwise, `false`.</returns>
  public static bool IsOSPlatform(OSPlatform osPlatform);
}
