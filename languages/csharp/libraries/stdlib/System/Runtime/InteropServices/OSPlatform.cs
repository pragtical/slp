using System.Runtime.InteropServices;

/// <summary>Represents an operating system platform.</summary>
public struct OSPlatform {

  /// <summary>Gets an object that represents the FreeBSD operating system.</summary>
  /// <returns>An object that represents the FreeBSD operating system.</returns>
  public static OSPlatform FreeBSD { get; }

  /// <summary>Gets an object that represents the Linux operating system.</summary>
  /// <returns>An object that represents the Linux operating system.</returns>
  public static OSPlatform Linux { get; }

  /// <summary>Gets an object that represents the OSX operating system.</summary>
  /// <returns>An object that represents the OSX operating system.</returns>
  public static OSPlatform OSX { get; }

  /// <summary>Gets an object that represents the Windows operating system.</summary>
  /// <returns>An object that represents the Windows operating system.</returns>
  public static OSPlatform Windows { get; }

  /// <summary>Creates a new `System.Runtime.InteropServices.OSPlatform` instance.</summary>
  /// <param name="osPlatform">The name of the platform that this instance represents.</param>
  /// <exception cref="T:System.ArgumentException">`osPlatform` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`osPlatform` is `null`.</exception>
  /// <returns>An object that represents the `osPlatform` operating system.</returns>
  public static OSPlatform Create(string osPlatform);

  /// <summary>Determines whether the current `System.Runtime.InteropServices.OSPlatform` instance is equal to the specified object.</summary>
  /// <param name="obj">`true` if `obj` is a `System.Runtime.InteropServices.OSPlatform` instance and its name is the same as the current object; otherwise, `false`.</param>
  /// <returns>`true` if `obj` is a `System.Runtime.InteropServices.OSPlatform` instance and its name is the same as the current object.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the current instance and the specified `System.Runtime.InteropServices.OSPlatform` instance are equal.</summary>
  /// <param name="other">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `other` are equal; otherwise, `false`.</returns>
  public bool Equals(OSPlatform other);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Returns the string representation of this `System.Runtime.InteropServices.OSPlatform` instance.</summary>
  /// <returns>A string that represents this `System.Runtime.InteropServices.OSPlatform` instance.</returns>
  public string ToString();
}
