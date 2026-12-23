using System.Reflection;

/// <summary>Defines a copyright custom attribute for an assembly manifest.</summary>
public class AssemblyCopyrightAttribute : Attribute {

  /// <summary>Gets copyright information.</summary>
  /// <returns>A string containing the copyright information.</returns>
  public string Copyright { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyCopyrightAttribute` class.</summary>
  /// <param name="copyright">The copyright information.</param>
  public AssemblyCopyrightAttribute(string copyright);
}
