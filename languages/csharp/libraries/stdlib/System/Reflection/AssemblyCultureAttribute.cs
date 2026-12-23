using System.Reflection;

/// <summary>Specifies which culture the assembly supports.</summary>
public class AssemblyCultureAttribute : Attribute {

  /// <summary>Gets the supported culture of the attributed assembly.</summary>
  /// <returns>A string containing the name of the supported culture.</returns>
  public string Culture { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyCultureAttribute` class with the culture supported by the assembly being attributed.</summary>
  /// <param name="culture">The culture supported by the attributed assembly.</param>
  public AssemblyCultureAttribute(string culture);
}
