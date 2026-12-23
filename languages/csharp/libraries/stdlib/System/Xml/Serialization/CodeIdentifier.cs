using System.Xml.Serialization;

/// <summary>Provides static methods to convert input text into names for code entities.</summary>
public class CodeIdentifier {

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.CodeIdentifier` class.</summary>
  public CodeIdentifier();

  /// <summary>Produces a camel-case string from an input string.</summary>
  /// <param name="identifier">The name of a code entity, such as a method parameter, typically taken from an XML element or attribute name.</param>
  /// <returns>A camel-case version of the parameter string.</returns>
  public static string MakeCamel(string identifier);

  /// <summary>Produces a Pascal-case string from an input string.</summary>
  /// <param name="identifier">The name of a code entity, such as a method parameter, typically taken from an XML element or attribute name.</param>
  /// <returns>A Pascal-case version of the parameter string.</returns>
  public static string MakePascal(string identifier);

  /// <summary>Produces a valid code entity name from an input string.</summary>
  /// <param name="identifier">The name of a code entity, such as a method parameter, typically taken from an XML element or attribute name.</param>
  /// <returns>A string that can be used as a code identifier, such as the name of a method parameter.</returns>
  public static string MakeValid(string identifier);
}
