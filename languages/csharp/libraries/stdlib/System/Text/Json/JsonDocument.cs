using System.Text.Json;

/// <summary>Provides a mechanism for examining the structural content of a JSON value without automatically instantiating data values.</summary>
public class JsonDocument {

  /// <summary>Gets the root element of this JSON document.</summary>
  /// <returns>A `System.Text.Json.JsonElement` representing the value of the document.</returns>
  public JsonElement RootElement { get; }

  /// <summary>Releases the resources used by this `System.Text.Json.JsonDocument` instance.</summary>
  public void Dispose();

  /// <summary>Parses a sequence as UTF-8-encoded text representing a single JSON value into a JsonDocument.</summary>
  /// <param name="utf8Json">The JSON text to parse.</param>
  /// <param name="options">Options to control the reader behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`utf8Json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains unsupported options.</exception>
  /// <returns>A JsonDocument representation of the JSON value.</returns>
  public static JsonDocument Parse(ReadOnlySequence<byte> utf8Json, JsonDocumentOptions options = default);

  /// <summary>Parses a `System.IO.Stream` as UTF-8-encoded data representing a single JSON value into a JsonDocument. The stream is read to completion.</summary>
  /// <param name="utf8Json">The JSON data to parse.</param>
  /// <param name="options">Options to control the reader behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`utf8Json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains unsupported options.</exception>
  /// <returns>A JsonDocument representation of the JSON value.</returns>
  public static JsonDocument Parse(Stream utf8Json, JsonDocumentOptions options = default);

  /// <summary>Parses memory as UTF-8-encoded text representing a single JSON value into a JsonDocument.</summary>
  /// <param name="utf8Json">The JSON text to parse.</param>
  /// <param name="options">Options to control the reader behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`utf8Json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains unsupported options.</exception>
  /// <returns>A JsonDocument representation of the JSON value.</returns>
  public static JsonDocument Parse(ReadOnlyMemory<byte> utf8Json, JsonDocumentOptions options = default);

  /// <summary>Parses text representing a single JSON value into a JsonDocument.</summary>
  /// <param name="json">The JSON text to parse.</param>
  /// <param name="options">Options to control the reader behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains unsupported options.</exception>
  /// <returns>A JsonDocument representation of the JSON value.</returns>
  public static JsonDocument Parse(ReadOnlyMemory<char> json, JsonDocumentOptions options = default);

  /// <summary>Parses text representing a single JSON string value into a JsonDocument.</summary>
  /// <param name="json">The JSON text to parse.</param>
  /// <param name="options">Options to control the reader behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains unsupported options.</exception>
  /// <returns>A JsonDocument representation of the JSON value.</returns>
  public static JsonDocument Parse(string json, JsonDocumentOptions options = default);

  /// <summary>Parses a `System.IO.Stream` as UTF-8-encoded data representing a single JSON value into a JsonDocument. The stream is read to completion.</summary>
  /// <param name="utf8Json">The JSON data to parse.</param>
  /// <param name="options">Options to control the reader behavior during parsing.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`utf8Json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains unsupported options.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task to produce a JsonDocument representation of the JSON value.</returns>
  public static Task<JsonDocument> ParseAsync(Stream utf8Json, JsonDocumentOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Parses one JSON value (including objects or arrays) from the provided reader.</summary>
  /// <param name="reader">The reader to read.</param>
  /// <exception cref="T:System.ArgumentException">`reader` contains unsupported options. -or- The current `reader` token does not start or represent a value.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">A value could not be read from the reader.</exception>
  /// <returns>A JsonDocument representing the value (and nested values) read from the reader.</returns>
  public static JsonDocument ParseValue(ref Utf8JsonReader reader);

  /// <summary>Attempts to parse one JSON value (including objects or arrays) from the provided reader.</summary>
  /// <param name="reader">The reader to read.</param>
  /// <param name="document">When the method returns, contains the parsed document.</param>
  /// <exception cref="T:System.ArgumentException">`reader` contains unsupported options. -or- The current `reader` token does not start or represent a value.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">A value could not be read from the reader.</exception>
  /// <returns>`true` if a value was read and parsed into a JsonDocument; `false` if the reader ran out of data while parsing. All other situations result in an exception being thrown.</returns>
  public static bool TryParseValue(ref Utf8JsonReader reader, out JsonDocument document);

  /// <summary>Writes the document to the provided writer as a JSON value.</summary>
  /// <param name="writer">The writer to which to write the document.</param>
  /// <exception cref="T:System.ArgumentNullException">The `writer` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.JsonElement.ValueKind` of this `System.Text.Json.JsonDocument.RootElement` would result in invalid JSON.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  public void WriteTo(Utf8JsonWriter writer);
}
