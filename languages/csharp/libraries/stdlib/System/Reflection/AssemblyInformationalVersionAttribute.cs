using System.Reflection;

/// <summary>Defines additional version information for an assembly manifest.</summary>
public class AssemblyInformationalVersionAttribute : Attribute {

  /// <summary>Gets version information.</summary>
  /// <returns>A string containing the version information.</returns>
  public string InformationalVersion { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyInformationalVersionAttribute` class.</summary>
  /// <param name="informationalVersion">The assembly version information.</param>
  public AssemblyInformationalVersionAttribute(string informationalVersion);
}
