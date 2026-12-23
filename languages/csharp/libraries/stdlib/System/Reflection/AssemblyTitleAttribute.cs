using System.Reflection;

/// <summary>Specifies a description for an assembly.</summary>
public class AssemblyTitleAttribute : Attribute {

  /// <summary>Gets assembly title information.</summary>
  /// <returns>The assembly title.</returns>
  public string Title { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyTitleAttribute` class.</summary>
  /// <param name="title">The assembly title.</param>
  public AssemblyTitleAttribute(string title);
}
