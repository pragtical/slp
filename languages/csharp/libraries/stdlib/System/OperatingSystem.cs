using System;

/// <summary>Represents information about an operating system, such as the version and platform identifier. This class cannot be inherited.</summary>
public class OperatingSystem {

  /// <summary>Gets a `System.PlatformID` enumeration value that identifies the operating system platform.</summary>
  /// <returns>One of the `System.PlatformID` values.</returns>
  public PlatformID Platform { get; }

  /// <summary>Gets the service pack version represented by this `System.OperatingSystem` object.</summary>
  /// <returns>The service pack version, if service packs are supported and at least one is installed; otherwise, an empty string ("").</returns>
  public string ServicePack { get; }

  /// <summary>Gets a `System.Version` object that identifies the operating system.</summary>
  /// <returns>A `System.Version` object that describes the major version, minor version, build, and revision numbers for the operating system.</returns>
  public Version Version { get; }

  /// <summary>Gets the concatenated string representation of the platform identifier, version, and service pack that are currently installed on the operating system.</summary>
  /// <returns>The string representation of the values returned by the `System.OperatingSystem.Platform`, `System.OperatingSystem.Version`, and `System.OperatingSystem.ServicePack` properties.</returns>
  public string VersionString { get; }

  /// <summary>Initializes a new instance of the `System.OperatingSystem` class, using the specified platform identifier value and version object.</summary>
  /// <param name="platform">One of the `System.PlatformID` values that indicates the operating system platform.</param>
  /// <param name="version">A `System.Version` object that indicates the version of the operating system.</param>
  /// <exception cref="T:System.ArgumentNullException">`version` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`platform` is not a `System.PlatformID` enumeration value.</exception>
  public OperatingSystem(PlatformID platform, Version version);

  /// <summary>Creates an `System.OperatingSystem` object that is identical to this instance.</summary>
  /// <returns>An `System.OperatingSystem` object that is a copy of this instance.</returns>
  public object Clone();

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` object with the data necessary to deserialize this instance.</summary>
  /// <param name="info">The object to populate with serialization information.</param>
  /// <param name="context">The place to store and retrieve serialized data. Reserved for future use.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Indicates whether the current application is running on Android.</summary>
  /// <returns>`true` if the current application is running on Android; `false` otherwise.</returns>
  public static bool IsAndroid();

  /// <summary>Checks if the Android version (returned by the Linux command `uname`) is greater than or equal to the specified version. This method can be used to guard APIs that were added in the specified version.</summary>
  /// <param name="major">The major release number.</param>
  /// <param name="minor">The minor release number.</param>
  /// <param name="build">The build release number.</param>
  /// <param name="revision">The revision release number.</param>
  /// <returns>`true` if the current application is running on an Android version that is at least what was specified in the parameters; `false` otherwise.</returns>
  public static bool IsAndroidVersionAtLeast(int major, int minor = 0, int build = 0, int revision = 0);

  /// <summary>Indicates whether the current application is running as WASM in a browser.</summary>
  /// <returns>`true` if the current application is running as WASM in a browser; `false` otherwise.</returns>
  public static bool IsBrowser();

  /// <summary>Indicates whether the current application is running on FreeBSD.</summary>
  /// <returns>`true` if the current application is running on FreeBSD; `false` otherwise.</returns>
  public static bool IsFreeBSD();

  /// <summary>Checks if the FreeBSD version (returned by the Linux command `uname`) is greater than or equal to the specified version. This method can be used to guard APIs that were added in the specified version.</summary>
  /// <param name="major">The major release number.</param>
  /// <param name="minor">The minor release number.</param>
  /// <param name="build">The build release number.</param>
  /// <param name="revision">The revision release number.</param>
  /// <returns>`true` if the current application is running on a FreeBSD version that is at least what was specified in the parameters; `false` otherwise.</returns>
  public static bool IsFreeBSDVersionAtLeast(int major, int minor = 0, int build = 0, int revision = 0);

  /// <summary>Indicates whether the current application is running on iOS or MacCatalyst.</summary>
  /// <returns>`true` if the current application is running on iOS or MacCatalyst; `false` otherwise.</returns>
  public static bool IsIOS();

  /// <summary>Checks if the iOS/MacCatalyst version (returned by `libobjc.get_operatingSystemVersion`) is greater than or equal to the specified version. This method can be used to guard APIs that were added in the specified iOS version.</summary>
  /// <param name="major">The major release number.</param>
  /// <param name="minor">The minor release number.</param>
  /// <param name="build">The build release number.</param>
  /// <returns>`true` if the current application is running on an iOS/MacCatalyst version that is at least what was specified in the parameters; `false` otherwise.</returns>
  public static bool IsIOSVersionAtLeast(int major, int minor = 0, int build = 0);

  /// <summary>Indicates whether the current application is running on Linux.</summary>
  /// <returns>`true` if the current application is running on Linux; `false` otherwise.</returns>
  public static bool IsLinux();

  /// <summary>Indicates whether the current application is running on Mac Catalyst.</summary>
  /// <returns>`true` if the current application is running on Mac Catalyst; `false` otherwise.</returns>
  public static bool IsMacCatalyst();

  /// <summary>Check for the Mac Catalyst version (iOS version as presented in Apple documentation) with a ≤ version comparison. Used to guard APIs that were added in the given Mac Catalyst release.</summary>
  /// <param name="major">The version major number.</param>
  /// <param name="minor">The version minor number.</param>
  /// <param name="build">The version build number.</param>
  /// <returns>`true` if the Mac Catalyst version is greater or equal than the specified version comparison; `false` otherwise.</returns>
  public static bool IsMacCatalystVersionAtLeast(int major, int minor = 0, int build = 0);

  /// <summary>Indicates whether the current application is running on macOS.</summary>
  /// <returns>`true` if the current application is running on macOS; `false` otherwise.</returns>
  public static bool IsMacOS();

  /// <summary>Checks if the macOS version (returned by `libobjc.get_operatingSystemVersion`) is greater than or equal to the specified version. This method can be used to guard APIs that were added in the specified macOS version.</summary>
  /// <param name="major">The major release number.</param>
  /// <param name="minor">The minor release number.</param>
  /// <param name="build">The build release number.</param>
  /// <returns>`true` if the current application is running on an macOS version that is at least what was specified in the parameters; `false` otherwise.</returns>
  public static bool IsMacOSVersionAtLeast(int major, int minor = 0, int build = 0);

  /// <summary>Indicates whether the current application is running on the specified platform.</summary>
  /// <param name="platform">The case-insensitive platform name. Examples: Browser, Linux, FreeBSD, Android, iOS, macOS, tvOS, watchOS, Windows.</param>
  /// <returns>`true` if the current application is running on the specified platform; `false` otherwise.</returns>
  public static bool IsOSPlatform(string platform);

  /// <summary>Checks if the operating system version is greater than or equal to the specified platform version. This method can be used to guard APIs that were added in the specified OS version.</summary>
  /// <param name="platform">The case-insensitive platform name. Examples: Browser, Linux, FreeBSD, Android, iOS, macOS, tvOS, watchOS, Windows.</param>
  /// <param name="major">The major release number.</param>
  /// <param name="minor">The minor release number (optional).</param>
  /// <param name="build">The build release number (optional).</param>
  /// <param name="revision">The revision release number (optional).</param>
  /// <returns>`true` if the current application is running on the specified platform and is at least in the version specified in the parameters; `false` otherwise.</returns>
  public static bool IsOSPlatformVersionAtLeast(string platform, int major, int minor = 0, int build = 0, int revision = 0);

  /// <summary>Indicates whether the current application is running on tvOS.</summary>
  /// <returns>`true` if the current application is running on tvOS; `false` otherwise.</returns>
  public static bool IsTvOS();

  /// <summary>Checks if the tvOS version (returned by `libobjc.get_operatingSystemVersion`) is greater than or equal to the specified version. This method can be used to guard APIs that were added in the specified tvOS version.</summary>
  /// <param name="major">The major release number.</param>
  /// <param name="minor">The minor release number.</param>
  /// <param name="build">The build release number.</param>
  /// <returns>`true` if the current application is running on a tvOS version that is at least what was specified in the parameters; `false` otherwise.</returns>
  public static bool IsTvOSVersionAtLeast(int major, int minor = 0, int build = 0);

  /// <summary>Indicates whether the current application is running as WASI.</summary>
  public static bool IsWasi();

  /// <summary>Indicates whether the current application is running on watchOS.</summary>
  /// <returns>`true` if the current application is running on watchOS; `false` otherwise.</returns>
  public static bool IsWatchOS();

  /// <summary>Checks if the watchOS version (returned by `libobjc.get_operatingSystemVersion`) is greater than or equal to the specified version. This method can be used to guard APIs that were added in the specified watchOS version.</summary>
  /// <param name="major">The major release number.</param>
  /// <param name="minor">The minor release number.</param>
  /// <param name="build">The build release number.</param>
  /// <returns>`true` if the current application is running on a watchOS version that is at least what was specified in the parameters; `false` otherwise.</returns>
  public static bool IsWatchOSVersionAtLeast(int major, int minor = 0, int build = 0);

  /// <summary>Indicates whether the current application is running on Windows.</summary>
  /// <returns>`true` if the current application is running on Windows; `false` otherwise.</returns>
  public static bool IsWindows();

  /// <summary>Checks if the Windows version (returned by `RtlGetVersion`) is greater than or equal to the specified version. This method can be used to guard APIs that were added in the specified Windows version.</summary>
  /// <param name="major">The major release number.</param>
  /// <param name="minor">The minor release number.</param>
  /// <param name="build">The build release number.</param>
  /// <param name="revision">The revision release number.</param>
  /// <returns>`true` if the current application is running on a Windows version that is at least what was specified in the parameters; `false` otherwise.</returns>
  public static bool IsWindowsVersionAtLeast(int major, int minor = 0, int build = 0, int revision = 0);

  /// <summary>Converts the value of this `System.OperatingSystem` object to its equivalent string representation.</summary>
  /// <returns>The string representation of the values returned by the `System.OperatingSystem.Platform`, `System.OperatingSystem.Version`, and `System.OperatingSystem.ServicePack` properties.</returns>
  public string ToString();
}
