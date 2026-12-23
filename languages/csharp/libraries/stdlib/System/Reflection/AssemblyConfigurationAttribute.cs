using System.Reflection;

/// <summary>Specifies the build configuration, such as retail or debug, for an assembly.</summary>
public class AssemblyConfigurationAttribute : Attribute {

  /// <summary>Gets assembly configuration information.</summary>
  /// <returns>A string containing the assembly configuration information.</returns>
  public string Configuration { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyConfigurationAttribute` class.</summary>
  /// <param name="configuration">The assembly configuration.</param>
  public AssemblyConfigurationAttribute(string configuration);
}
