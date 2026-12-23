using System.Text.Json;

/// <summary>Defines how the `System.Text.Json.Utf8JsonReader` struct handles comments.</summary>
public enum JsonCommentHandling {

  /// <summary>Doesn't allow comments within the JSON input. Comments are treated as invalid JSON if found, and a `System.Text.Json.JsonException` is thrown. This is the default value.</summary>
  Disallow,

  /// <summary>Allows comments within the JSON input and ignores them. The `System.Text.Json.Utf8JsonReader` behaves as if no comments are present.</summary>
  Skip,

  /// <summary>Allows comments within the JSON input and treats them as valid tokens. While reading, the caller can access the comment values.</summary>
  Allow,
}
