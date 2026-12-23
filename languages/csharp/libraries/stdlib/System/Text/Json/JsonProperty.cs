using System.Text.Json;

/// <summary>Represents a single property for a JSON object.</summary>
public struct JsonProperty {

  /// <summary>Gets the name of this property.</summary>
  /// <returns>The name of this property.</returns>
  public string Name { get; }

  /// <summary>Gets the value of this property.</summary>
  /// <returns>The value of this property.</returns>
  public JsonElement Value { get; }

  /// <summary>Compares the specified UTF-8 encoded text to the name of this property.</summary>
  /// <param name="utf8Text">The UTF-8 encoded text to compare against.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Type` is not `System.Text.Json.JsonTokenType.PropertyName`.</exception>
  /// <returns>`true` if the name of this property has the same UTF-8 encoding as `utf8Text`; otherwise, `false`.</returns>
  public bool NameEquals(ReadOnlySpan<byte> utf8Text);

  /// <summary>Compares the specified text as a character span to the name of this property.</summary>
  /// <param name="text">The text to compare against.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Type` is not `System.Text.Json.JsonTokenType.PropertyName`.</exception>
  /// <returns>`true` if the name of this property matches `text`; otherwise, `false`.</returns>
  public bool NameEquals(ReadOnlySpan<char> text);

  /// <summary>Compares the specified string to the name of this property.</summary>
  /// <param name="text">The text to compare against.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Type` is not `System.Text.Json.JsonTokenType.PropertyName`.</exception>
  /// <returns>`true` if the name of this property matches `text`; otherwise `false`.</returns>
  public bool NameEquals(string text);

  /// <summary>Provides a string representation of the property for debugging purposes.</summary>
  /// <returns>A string containing the uninterpreted value of the property, beginning at the declaring open-quote and ending at the last character that is part of the value.</returns>
  public string ToString();

  /// <summary>Writes the property to the provided writer as a named JSON object property.</summary>
  /// <param name="writer">The writer to which to write the property.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`System.Text.Json.JsonProperty.Name` is too large to be a JSON object property.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.JsonElement.ValueKind` of this JSON property's `System.Text.Json.JsonProperty.Value` would result in invalid JSON.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  public void WriteTo(Utf8JsonWriter writer);
}
