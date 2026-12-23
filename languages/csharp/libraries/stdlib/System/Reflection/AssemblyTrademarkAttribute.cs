using System.Reflection;

/// <summary>Defines a trademark custom attribute for an assembly manifest.</summary>
public class AssemblyTrademarkAttribute : Attribute {

  /// <summary>Gets trademark information.</summary>
  /// <returns>A `String` containing trademark information.</returns>
  public string Trademark { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyTrademarkAttribute` class.</summary>
  /// <param name="trademark">The trademark information.</param>
  public AssemblyTrademarkAttribute(string trademark);
}
