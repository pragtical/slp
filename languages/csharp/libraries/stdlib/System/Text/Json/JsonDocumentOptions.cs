using System.Text.Json;

/// <summary>Provides the ability for the user to define custom behavior when parsing JSON to create a `System.Text.Json.JsonDocument`.</summary>
public struct JsonDocumentOptions {

  /// <summary>Defines whether duplicate property names are allowed when deserializing JSON objects.</summary>
  public bool AllowDuplicateProperties { get; set; }

  /// <summary>Gets or sets a value that indicates whether an extra comma at the end of a list of JSON values in an object or array is allowed (and ignored) within the JSON payload being read.</summary>
  /// <returns>`true` if an extra comma at the end of a list of JSON values in an object or array is allowed; otherwise, `false`. Default is `false`</returns>
  public bool AllowTrailingCommas { get; set; }

  /// <summary>Gets or sets a value that determines how the `System.Text.Json.JsonDocument` handles comments when reading through the JSON data.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The comment handling enum is set to a value that is not supported (or not within the `System.Text.Json.JsonCommentHandling` enum range).</exception>
  /// <returns>One of the enumeration values that indicates how comments are handled.</returns>
  public JsonCommentHandling CommentHandling { get; set; }

  /// <summary>Gets or sets the maximum depth allowed when parsing JSON data, with the default (that is, 0) indicating a maximum depth of 64.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The max depth is set to a negative value.</exception>
  /// <returns>The maximum depth allowed when parsing JSON data.</returns>
  public int MaxDepth { get; set; }
}
