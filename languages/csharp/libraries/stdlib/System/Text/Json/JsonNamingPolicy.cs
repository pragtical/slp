using System.Text.Json;

/// <summary>Determines the naming policy used to convert a string-based name to another format, such as a camel-casing format.</summary>
public class JsonNamingPolicy {

  /// <summary>Gets the naming policy for camel-casing.</summary>
  /// <returns>The naming policy for camel-casing.</returns>
  public static JsonNamingPolicy CamelCase { get; }

  /// <summary>Gets the naming policy for lowercase kebab-casing.</summary>
  public static JsonNamingPolicy KebabCaseLower { get; }

  /// <summary>Gets the naming policy for uppercase kebab-casing.</summary>
  public static JsonNamingPolicy KebabCaseUpper { get; }

  /// <summary>Access the `JsonNamingPolicy` property `JsonNamingPolicy.PascalCase`.</summary>
  public static JsonNamingPolicy PascalCase { get; }

  /// <summary>Gets the naming policy for lowercase snake-casing.</summary>
  public static JsonNamingPolicy SnakeCaseLower { get; }

  /// <summary>Gets the naming policy for uppercase snake-casing.</summary>
  public static JsonNamingPolicy SnakeCaseUpper { get; }

  /// <summary>When overridden in a derived class, converts the specified name according to the policy.</summary>
  /// <param name="name">The name to convert.</param>
  /// <returns>The converted name.</returns>
  public string ConvertName(string name);
}
