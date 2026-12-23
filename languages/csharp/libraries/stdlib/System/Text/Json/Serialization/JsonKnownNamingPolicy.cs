using System.Text.Json.Serialization;

/// <summary>The `System.Text.Json.JsonNamingPolicy` to be used at run time.</summary>
public enum JsonKnownNamingPolicy {

  /// <summary>Specifies that JSON property names should not be converted.</summary>
  Unspecified,

  /// <summary>Specifies that the built-in `System.Text.Json.JsonNamingPolicy.CamelCase` be used to convert JSON property names.</summary>
  CamelCase,

  /// <summary>Specifies that the built-in `System.Text.Json.JsonNamingPolicy.SnakeCaseLower` policy be used to convert JSON property names.</summary>
  SnakeCaseLower,

  /// <summary>Specifies that the built-in `System.Text.Json.JsonNamingPolicy.SnakeCaseUpper` policy be used to convert JSON property names.</summary>
  SnakeCaseUpper,

  /// <summary>Specifies that the built-in `System.Text.Json.JsonNamingPolicy.KebabCaseLower` be used to convert JSON property names.</summary>
  KebabCaseLower,

  /// <summary>Specifies that the built-in `System.Text.Json.JsonNamingPolicy.KebabCaseUpper` policy be used to convert JSON property names.</summary>
  KebabCaseUpper,

  /// <summary>Read `JsonKnownNamingPolicy.PascalCase` as a `JsonKnownNamingPolicy` value.</summary>
  PascalCase,
}
