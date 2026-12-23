using System.Runtime.Versioning;

/// <summary>Represents the name of a version of .NET.</summary>
public class FrameworkName {

  /// <summary>Gets the full name of this `System.Runtime.Versioning.FrameworkName` object.</summary>
  /// <returns>The full name of this `System.Runtime.Versioning.FrameworkName` object.</returns>
  public string FullName { get; }

  /// <summary>Gets the identifier of this `System.Runtime.Versioning.FrameworkName` object.</summary>
  /// <returns>The identifier of this `System.Runtime.Versioning.FrameworkName` object.</returns>
  public string Identifier { get; }

  /// <summary>Gets the profile name of this `System.Runtime.Versioning.FrameworkName` object.</summary>
  /// <returns>The profile name of this `System.Runtime.Versioning.FrameworkName` object.</returns>
  public string Profile { get; }

  /// <summary>Gets the version of this `System.Runtime.Versioning.FrameworkName` object.</summary>
  /// <returns>An object that contains version information about this `System.Runtime.Versioning.FrameworkName` object.</returns>
  public Version Version { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.FrameworkName` class from a string that contains information about a version of .NET.</summary>
  /// <param name="frameworkName">A string that contains .NET Framework version information.</param>
  /// <exception cref="T:System.ArgumentException">`frameworkName` is `System.String.Empty`. -or- `frameworkName` has fewer than two components or more than three components. -or- `frameworkName` does not include a major and minor version number. -or- `frameworkName` does not include a valid version number.</exception>
  /// <exception cref="T:System.ArgumentNullException">`frameworkName` is `null`.</exception>
  public FrameworkName(string frameworkName);

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.FrameworkName` class from a string and a `System.Version` object that identify a .NET version.</summary>
  /// <param name="identifier">A string that identifies a .NET Framework version.</param>
  /// <param name="version">An object that contains .NET Framework version information.</param>
  /// <exception cref="T:System.ArgumentException">`identifier` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identifier` is `null`. -or- `version` is `null`.</exception>
  public FrameworkName(string identifier, Version version);

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.FrameworkName` class from a string, a `System.Version` object that identifies a .NET version, and a profile name.</summary>
  /// <param name="identifier">A string that identifies a .NET Framework version.</param>
  /// <param name="version">An object that contains .NET Framework version information.</param>
  /// <param name="profile">A profile name.</param>
  /// <exception cref="T:System.ArgumentException">`identifier` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`identifier` is `null`. -or- `version` is `null`.</exception>
  public FrameworkName(string identifier, Version version, string profile);

  /// <summary>Returns a value that indicates whether this `System.Runtime.Versioning.FrameworkName` instance represents the same .NET version as a specified object.</summary>
  /// <param name="obj">The object to compare to the current instance.</param>
  /// <returns>`true` if every component of the current `System.Runtime.Versioning.FrameworkName` object matches the corresponding component of `obj`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value that indicates whether this `System.Runtime.Versioning.FrameworkName` instance represents the same .NET version as a specified `System.Runtime.Versioning.FrameworkName` instance.</summary>
  /// <param name="other">The object to compare to the current instance.</param>
  /// <returns>`true` if every component of the current `System.Runtime.Versioning.FrameworkName` object matches the corresponding component of `other`; otherwise, `false`.</returns>
  public bool Equals(FrameworkName other);

  /// <summary>Returns the hash code for the `System.Runtime.Versioning.FrameworkName` object.</summary>
  /// <returns>A 32-bit signed integer that represents the hash code of this instance.</returns>
  public int GetHashCode();

  /// <summary>Returns the string representation of this `System.Runtime.Versioning.FrameworkName` object.</summary>
  /// <returns>A string that represents this `System.Runtime.Versioning.FrameworkName` object.</returns>
  public string ToString();
}
