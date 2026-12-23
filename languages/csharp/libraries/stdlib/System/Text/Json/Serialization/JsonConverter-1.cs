using System.Text.Json.Serialization;

/// <summary>Converts an object or value to or from JSON.</summary>
public class JsonConverter<T> : JsonConverter {

  /// <summary>Gets a value that indicates whether `null` should be passed to the converter on serialization, and whether `System.Text.Json.JsonTokenType.Null` should be passed on deserialization.</summary>
  public bool HandleNull { get; }

  /// <summary>Gets the type being converted by the current converter instance.</summary>
  public Type Type { get; }

  /// <summary>Determines whether the specified type can be converted.</summary>
  /// <param name="typeToConvert">The type to compare against.</param>
  /// <returns>`true` if the type can be converted; otherwise, `false`.</returns>
  public bool CanConvert(Type typeToConvert);

  /// <summary>Reads and converts the JSON to type `T`.</summary>
  /// <param name="reader">The reader.</param>
  /// <param name="typeToConvert">The type to convert.</param>
  /// <param name="options">An object that specifies serialization options to use.</param>
  /// <returns>The converted value.</returns>
  public T Read(ref Utf8JsonReader reader, Type typeToConvert, JsonSerializerOptions options);

  /// <summary>Reads a dictionary key from a JSON property name.</summary>
  /// <param name="reader">The `System.Text.Json.Utf8JsonReader` to read from.</param>
  /// <param name="typeToConvert">The type to convert.</param>
  /// <param name="options">The options to use when reading the value.</param>
  /// <returns>The value that was converted.</returns>
  public T ReadAsPropertyName(ref Utf8JsonReader reader, Type typeToConvert, JsonSerializerOptions options);

  /// <summary>Writes a specified value as JSON.</summary>
  /// <param name="writer">The writer to write to.</param>
  /// <param name="value">The value to convert to JSON.</param>
  /// <param name="options">An object that specifies serialization options to use.</param>
  public void Write(Utf8JsonWriter writer, T value, JsonSerializerOptions options);

  /// <summary>Writes a dictionary key as a JSON property name.</summary>
  /// <param name="writer">The `System.Text.Json.Utf8JsonWriter` to write to.</param>
  /// <param name="value">The value to convert. The value of `System.Text.Json.Serialization.JsonConverter.HandleNull` determines if the converter handles `null` values.</param>
  /// <param name="options">The options to use when writing the value.</param>
  public void WriteAsPropertyName(Utf8JsonWriter writer, T value, JsonSerializerOptions options);
}
