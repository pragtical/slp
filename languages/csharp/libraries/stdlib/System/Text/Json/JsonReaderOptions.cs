using System.Text.Json;

/// <summary>Provides the ability for the user to define custom behavior when reading JSON.</summary>
public struct JsonReaderOptions {

  /// <summary>Gets or sets a value that defines whether an extra comma at the end of a list of JSON values in an object or array is allowed (and ignored) within the JSON payload being read.</summary>
  /// <returns>`true` if an extra comma is allowed; otherwise, `false`.</returns>
  public bool AllowTrailingCommas { get; set; }

  /// <summary>Gets or sets a value that indicates whether the `System.Text.Json.Utf8JsonReader` should tolerate zero or more top-level JSON values that are whitespace separated.</summary>
  /// <exception cref="T:System.Text.Json.JsonException">Trailing content was encountered after the first top-level JSON value.</exception>
  /// <returns>`true` if the `System.Text.Json.Utf8JsonReader` should tolerate zero or more top-level JSON values that are whitespace separated. The default is `false`.</returns>
  public bool AllowMultipleValues { get; set; }

  /// <summary>Gets or sets a value that determines how the `System.Text.Json.Utf8JsonReader` handles comments when reading through the JSON data.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is not a member of the `System.Text.Json.JsonCommentHandling` enumeration.</exception>
  /// <returns>One of the enumeration values that indicates how comments are handled.</returns>
  public JsonCommentHandling CommentHandling { get; set; }

  /// <summary>Gets or sets the maximum depth allowed when reading JSON, with the default (that is, 0) indicating a maximum depth of 64.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The maximum depth is being set to a negative value.</exception>
  /// <returns>The maximum depth allowed when reading JSON.</returns>
  public int MaxDepth { get; set; }
}
