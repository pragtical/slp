using System.Runtime.Versioning;

/// <summary>Identifies the version of .NET that a particular assembly was compiled against.</summary>
public class TargetFrameworkAttribute : Attribute {

  /// <summary>Gets the display name of the .NET version against which an assembly was built.</summary>
  /// <returns>The display name of the .NET version.</returns>
  public string FrameworkDisplayName { get; set; }

  /// <summary>Gets the name of the .NET version against which a particular assembly was compiled.</summary>
  /// <returns>The name of the .NET version with which the assembly was compiled.</returns>
  public string FrameworkName { get; }

  /// <summary>Initializes an instance of the `System.Runtime.Versioning.TargetFrameworkAttribute` class by specifying the .NET version against which an assembly was built.</summary>
  /// <param name="frameworkName">The version of .NET against which the assembly was built.</param>
  /// <exception cref="T:System.ArgumentNullException">`frameworkName` is `null`.</exception>
  public TargetFrameworkAttribute(string frameworkName);
}
