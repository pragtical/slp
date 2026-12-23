using System.Text.Json.Serialization;

/// <summary>Determines how `System.Text.Json.JsonSerializer` handles numbers when serializing and deserializing.</summary>
public enum JsonNumberHandling {

  /// <summary>Numbers will only be read from `System.Text.Json.JsonTokenType.Number` tokens and will only be written as JSON numbers (without quotes).</summary>
  Strict,

  /// <summary>Numbers can be read from `System.Text.Json.JsonTokenType.String` tokens. Does not prevent numbers from being read from `System.Text.Json.JsonTokenType.Number` token.</summary>
  AllowReadingFromString,

  /// <summary>Numbers will be written as JSON strings (with quotes), not as JSON numbers.</summary>
  WriteAsString,

  /// <summary>The "NaN", "Infinity", and "-Infinity" `System.Text.Json.JsonTokenType.String` tokens can be read as floating-point constants, and the `System.Single` and `System.Double` values for these constants will be written as their corresponding JSON string representations.</summary>
  AllowNamedFloatingPointLiterals,
}
