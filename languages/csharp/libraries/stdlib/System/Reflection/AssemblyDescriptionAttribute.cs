using System.Reflection;

/// <summary>Provides a text description for an assembly.</summary>
public class AssemblyDescriptionAttribute : Attribute {

  /// <summary>Gets assembly description information.</summary>
  /// <returns>A string containing the assembly description.</returns>
  public string Description { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyDescriptionAttribute` class.</summary>
  /// <param name="description">The assembly description.</param>
  public AssemblyDescriptionAttribute(string description);
}
