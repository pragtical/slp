using System.Reflection;

/// <summary>Defines a company name custom attribute for an assembly manifest.</summary>
public class AssemblyCompanyAttribute : Attribute {

  /// <summary>Gets company name information.</summary>
  /// <returns>A string containing the company name.</returns>
  public string Company { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyCompanyAttribute` class.</summary>
  /// <param name="company">The company name information.</param>
  public AssemblyCompanyAttribute(string company);
}
