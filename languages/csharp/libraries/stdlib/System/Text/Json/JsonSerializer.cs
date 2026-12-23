using System.Text.Json;

/// <summary>Provides functionality to serialize objects or value types to JSON and to deserialize JSON into objects or value types.</summary>
public class JsonSerializer {

  /// <summary>Gets a value that indicates whether unconfigured `System.Text.Json.JsonSerializerOptions` instances should default to the reflection-based `System.Text.Json.Serialization.Metadata.DefaultJsonTypeInfoResolver`.</summary>
  public static bool IsReflectionEnabledByDefault { get; }

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into an instance specified by the `jsonTypeInfo`. The Stream will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, or there is remaining data in the Stream.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static object Deserialize(Stream utf8Json, JsonTypeInfo jsonTypeInfo);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `returnType`. The Stream will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, the `returnType` is not compatible with the JSON, or there is remaining data in the Stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(Stream utf8Json, Type returnType, JsonSerializerOptions options = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `returnType`. The Stream will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json`, `returnType`, or `context` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, the `returnType` is not compatible with the JSON, or there is remaining data in the Stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method on the provided `context` did not return a compatible `System.Text.Json.Serialization.Metadata.JsonTypeInfo` for `returnType`.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(Stream utf8Json, Type returnType, JsonSerializerContext context);

  /// <summary>Parses the UTF-8 encoded text representing a single JSON value into an instance specified by the `jsonTypeInfo`.</summary>
  /// <param name="utf8Json">JSON text to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, or there is remaining data in the buffer.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static object Deserialize(ReadOnlySpan<byte> utf8Json, JsonTypeInfo jsonTypeInfo);

  /// <summary>Parses the UTF-8 encoded text representing a single JSON value into an instance of a specified type.</summary>
  /// <param name="utf8Json">The JSON text to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.ArgumentNullException">`returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `returnType` is not compatible with the JSON. -or- There is remaining data in the span beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(ReadOnlySpan<byte> utf8Json, Type returnType, JsonSerializerOptions options = default);

  /// <summary>Parses the UTF-8 encoded text representing a single JSON value into a `returnType`.</summary>
  /// <param name="utf8Json">JSON text to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentNullException">`returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `returnType` is not compatible with the JSON, or there is remaining data in the Stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method on the provided `context` did not return a compatible `System.Text.Json.Serialization.Metadata.JsonTypeInfo` for `returnType`.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(ReadOnlySpan<byte> utf8Json, Type returnType, JsonSerializerContext context);

  /// <summary>Parses the text representing a single JSON value into an instance specified by the `jsonTypeInfo`.</summary>
  /// <param name="json">JSON text to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static object Deserialize(ReadOnlySpan<char> json, JsonTypeInfo jsonTypeInfo);

  /// <summary>Parses the text representing a single JSON value into an instance of a specified type.</summary>
  /// <param name="json">The JSON text to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.ArgumentNullException">`returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `returnType` is not compatible with the JSON. -or- There is remaining data in the span beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(ReadOnlySpan<char> json, Type returnType, JsonSerializerOptions options = default);

  /// <summary>Parses the text representing a single JSON value into a `returnType`.</summary>
  /// <param name="json">JSON text to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` or `returnType` is `null`. -or- `context` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `returnType` is not compatible with the JSON. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(ReadOnlySpan<char> json, Type returnType, JsonSerializerContext context);

  /// <summary>Parses the text representing a single JSON value into an instance specified by the `jsonTypeInfo`.</summary>
  /// <param name="json">JSON text to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` is `null`. -or- `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static object Deserialize(string json, JsonTypeInfo jsonTypeInfo);

  /// <summary>Parses the text representing a single JSON value into an instance of a specified type.</summary>
  /// <param name="json">The JSON text to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` or `returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `TValue` is not compatible with the JSON. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(string json, Type returnType, JsonSerializerOptions options = default);

  /// <summary>Parses the text representing a single JSON value into a `returnType`.</summary>
  /// <param name="json">JSON text to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` or `returnType` is `null`. -or- `context` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `returnType` is not compatible with the JSON. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(string json, Type returnType, JsonSerializerContext context);

  /// <summary>Converts the `System.Text.Json.JsonDocument` representing a single JSON value into an instance specified by the `jsonTypeInfo`.</summary>
  /// <param name="document">The `System.Text.Json.JsonDocument` to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`document` is `null`. -or- `jsonTypeInfo` is `null`.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static object Deserialize(JsonDocument document, JsonTypeInfo jsonTypeInfo);

  /// <summary>Converts the `System.Text.Json.JsonDocument` representing a single JSON value into a `returnType`.</summary>
  /// <param name="document">The `System.Text.Json.JsonDocument` to convert.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.ArgumentNullException">`document` or `returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`returnType` is not compatible with the JSON.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(JsonDocument document, Type returnType, JsonSerializerOptions options = default);

  /// <summary>Converts the `System.Text.Json.JsonDocument` representing a single JSON value into a `returnType`.</summary>
  /// <param name="document">The `System.Text.Json.JsonDocument` to convert.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentNullException">`document` is `null`. -or- `returnType` is `null`. -or- `context` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `returnType` is not compatible with the JSON. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(JsonDocument document, Type returnType, JsonSerializerContext context);

  /// <summary>Converts the `System.Text.Json.JsonElement` representing a single JSON value into an instance specified by the `jsonTypeInfo`.</summary>
  /// <param name="element">The `System.Text.Json.JsonElement` to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static object Deserialize(JsonElement element, JsonTypeInfo jsonTypeInfo);

  /// <summary>Converts the `System.Text.Json.JsonElement` representing a single JSON value into a `returnType`.</summary>
  /// <param name="element">The `System.Text.Json.JsonElement` to convert.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.ArgumentNullException">`returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`returnType` is not compatible with the JSON.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(JsonElement element, Type returnType, JsonSerializerOptions options = default);

  /// <summary>Converts the `System.Text.Json.JsonElement` representing a single JSON value into a `returnType`.</summary>
  /// <param name="element">The `System.Text.Json.JsonElement` to convert.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentNullException">`returnType` is `null`. -or- `context` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `returnType` is not compatible with the JSON. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(JsonElement element, Type returnType, JsonSerializerContext context);

  /// <summary>Converts the `System.Text.Json.Nodes.JsonNode` representing a single JSON value into an instance specified by the `jsonTypeInfo`.</summary>
  /// <param name="node">The `System.Text.Json.Nodes.JsonNode` to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static object Deserialize(JsonNode node, JsonTypeInfo jsonTypeInfo);

  /// <summary>Converts the `System.Text.Json.Nodes.JsonNode` representing a single JSON value into a `returnType`.</summary>
  /// <param name="node">The `System.Text.Json.Nodes.JsonNode` to convert.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`returnType` is not compatible with the JSON.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(JsonNode node, Type returnType, JsonSerializerOptions options = default);

  /// <summary>Converts the `System.Text.Json.Nodes.JsonNode` representing a single JSON value into a `returnType`.</summary>
  /// <param name="node">The `System.Text.Json.Nodes.JsonNode` to convert.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentNullException">`returnType` is `null`. -or- `context` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `returnType` is not compatible with the JSON. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(JsonNode node, Type returnType, JsonSerializerContext context);

  /// <summary>Reads one JSON value (including objects or arrays) from the provided reader into an instance specified by the `jsonTypeInfo`.</summary>
  /// <param name="reader">The reader to read.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `jsonTypeInfo` is not compatible with the JSON, or a value could not be read from the reader.</exception>
  /// <exception cref="T:System.ArgumentException">`reader` is using unsupported options.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static object Deserialize(ref Utf8JsonReader reader, JsonTypeInfo jsonTypeInfo);

  /// <summary>Reads one JSON value (including objects or arrays) from the provided reader and converts it into an instance of a specified type.</summary>
  /// <param name="reader">The reader to read the JSON from.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the serializer behavior during reading.</param>
  /// <exception cref="T:System.ArgumentNullException">`returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `returnType` is not compatible with the JSON. -or- A value could not be read from the reader.</exception>
  /// <exception cref="T:System.ArgumentException">`reader` is using unsupported options.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(ref Utf8JsonReader reader, Type returnType, JsonSerializerOptions options = default);

  /// <summary>Reads one JSON value (including objects or arrays) from the provided reader into a `returnType`.</summary>
  /// <param name="reader">The reader to read.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentNullException">`returnType` or `context` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `returnType` is not compatible with the JSON, or a value could not be read from the reader.</exception>
  /// <exception cref="T:System.ArgumentException">`reader` is using unsupported options.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method on the provided `context` did not return a compatible `System.Text.Json.Serialization.Metadata.JsonTypeInfo` for `returnType`.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static object Deserialize(ref Utf8JsonReader reader, Type returnType, JsonSerializerContext context);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into an instance specified by the `jsonTypeInfo`. The PipeReader will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, or there is remaining data in the PipeReader.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static ValueTask<object> DeserializeAsync(PipeReader utf8Json, JsonTypeInfo jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `returnType`. The PipeReader will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, the `returnType` is not compatible with the JSON, or there is remaining data in the PipeReader.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static ValueTask<object> DeserializeAsync(PipeReader utf8Json, Type returnType, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `returnType`. The PipeReader will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json`, `returnType`, or `context` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, the `returnType` is not compatible with the JSON, or there is remaining data in the PipeReader.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method on the provided `context` did not return a compatible `System.Text.Json.Serialization.Metadata.JsonTypeInfo` for `returnType`.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static ValueTask<object> DeserializeAsync(PipeReader utf8Json, Type returnType, JsonSerializerContext context, CancellationToken cancellationToken = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into an instance specified by the `jsonTypeInfo`. The Stream will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, or there is remaining data in the Stream.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `jsonTypeInfo` representation of the JSON value.</returns>
  public static ValueTask<object> DeserializeAsync(Stream utf8Json, JsonTypeInfo jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously reads the UTF-8 encoded text representing a single JSON value into an instance of a specified type. The stream will be read to completion.</summary>
  /// <param name="utf8Json">The JSON data to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <param name="cancellationToken">A cancellation token that may be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `returnType` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `TValue` is not compatible with the JSON. -or- There is remaining data in the stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static ValueTask<object> DeserializeAsync(Stream utf8Json, Type returnType, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `returnType`. The Stream will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="returnType">The type of the object to convert to and return.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json`, `returnType`, or `context` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, the `returnType` is not compatible with the JSON, or there is remaining data in the Stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `returnType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method on the provided `context` did not return a compatible `System.Text.Json.Serialization.Metadata.JsonTypeInfo` for `returnType`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `returnType` representation of the JSON value.</returns>
  public static ValueTask<object> DeserializeAsync(Stream utf8Json, Type returnType, JsonSerializerContext context, CancellationToken cancellationToken = default);

  /// <summary>Wraps the UTF-8 encoded text into an `System.Collections.Generic.IAsyncEnumerable` that can be used to deserialize sequences of JSON values in a streaming manner.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="topLevelValues">`true` to deserialize from a sequence of top-level JSON values, or `false` to deserialize from a single top-level array.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` representation of the provided JSON sequence.</returns>
  public static IAsyncEnumerable<TValue> DeserializeAsyncEnumerable<TValue>(PipeReader utf8Json, bool topLevelValues, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Wraps the UTF-8 encoded text into an `System.Collections.Generic.IAsyncEnumerable` that can be used to deserialize root-level JSON arrays in a streaming manner.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` representation of the provided JSON array.</returns>
  public static IAsyncEnumerable<TValue> DeserializeAsyncEnumerable<TValue>(PipeReader utf8Json, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Wraps the UTF-8 encoded text into an `System.Collections.Generic.IAsyncEnumerable` that can be used to deserialize sequences of JSON values in a streaming manner.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the element type to convert.</param>
  /// <param name="topLevelValues">Whether to deserialize from a sequence of top-level JSON values.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` representation of the provided JSON sequence.</returns>
  public static IAsyncEnumerable<TValue> DeserializeAsyncEnumerable<TValue>(PipeReader utf8Json, JsonTypeInfo<TValue> jsonTypeInfo, bool topLevelValues, CancellationToken cancellationToken = default);

  /// <summary>Wraps the UTF-8 encoded text into an `System.Collections.Generic.IAsyncEnumerable` that can be used to deserialize root-level JSON arrays in a streaming manner.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the element type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` representation of the provided JSON array.</returns>
  public static IAsyncEnumerable<TValue> DeserializeAsyncEnumerable<TValue>(PipeReader utf8Json, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Wraps the UTF-8 encoded text into an `System.Collections.Generic.IAsyncEnumerable` that can be used to deserialize sequences of JSON values in a streaming manner.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="topLevelValues">`true` to deserialize from a sequence of top-level JSON values, or `false` to deserialize from a single top-level array.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` representation of the provided JSON sequence.</returns>
  public static IAsyncEnumerable<TValue> DeserializeAsyncEnumerable<TValue>(Stream utf8Json, bool topLevelValues, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Wraps the UTF-8 encoded text into an `System.Collections.Generic.IAsyncEnumerable` that can be used to deserialize root-level JSON arrays in a streaming manner.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` representation of the provided JSON array.</returns>
  public static IAsyncEnumerable<TValue> DeserializeAsyncEnumerable<TValue>(Stream utf8Json, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Wraps the UTF-8 encoded text into an `System.Collections.Generic.IAsyncEnumerable` that can be used to deserialize sequences of JSON values in a streaming manner.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the element type to convert.</param>
  /// <param name="topLevelValues">Whether to deserialize from a sequence of top-level JSON values.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` representation of the provided JSON sequence.</returns>
  public static IAsyncEnumerable<TValue> DeserializeAsyncEnumerable<TValue>(Stream utf8Json, JsonTypeInfo<TValue> jsonTypeInfo, bool topLevelValues, CancellationToken cancellationToken = default);

  /// <summary>Wraps the UTF-8 encoded text into an `System.Collections.Generic.IAsyncEnumerable` that can be used to deserialize root-level JSON arrays in a streaming manner.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the element type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` representation of the provided JSON array.</returns>
  public static IAsyncEnumerable<TValue> DeserializeAsyncEnumerable<TValue>(Stream utf8Json, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `TValue`. The PipeReader will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `TValue` is not compatible with the JSON, or there is remaining data in the PipeReader.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static ValueTask<TValue> DeserializeAsync<TValue>(PipeReader utf8Json, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `TValue`. The PipeReader will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `TValue` is not compatible with the JSON, or there is remaining data in the PipeReader.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static ValueTask<TValue> DeserializeAsync<TValue>(PipeReader utf8Json, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously reads the UTF-8 encoded text representing a single JSON value into an instance of a type specified by a generic type parameter. The stream will be read to completion.</summary>
  /// <param name="utf8Json">The JSON data to parse.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <param name="cancellationToken">A token that may be used to cancel the read operation.</param>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `TValue` is not compatible with the JSON. -or- There is remaining data in the stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json`is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static ValueTask<TValue> DeserializeAsync<TValue>(Stream utf8Json, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `TValue`. The Stream will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the read operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `TValue` is not compatible with the JSON, or there is remaining data in the Stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static ValueTask<TValue> DeserializeAsync<TValue>(Stream utf8Json, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `TValue`. The Stream will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="options">Options to control the behavior during reading.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `TValue` is not compatible with the JSON, or there is remaining data in the Stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(Stream utf8Json, JsonSerializerOptions options = default);

  /// <summary>Reads the UTF-8 encoded text representing a single JSON value into a `TValue`. The Stream will be read to completion.</summary>
  /// <param name="utf8Json">JSON data to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `TValue` is not compatible with the JSON, or there is remaining data in the Stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(Stream utf8Json, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Parses the UTF-8 encoded text representing a single JSON value into an instance of the type specified by a generic type parameter.</summary>
  /// <param name="utf8Json">The JSON text to parse.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `TValue` is not compatible with the JSON. -or- There is remaining data in the span beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(ReadOnlySpan<byte> utf8Json, JsonSerializerOptions options = default);

  /// <summary>Parses the UTF-8 encoded text representing a single JSON value into a `TValue`.</summary>
  /// <param name="utf8Json">JSON text to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `TValue` is not compatible with the JSON, or there is remaining data in the Stream.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(ReadOnlySpan<byte> utf8Json, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Parses the text representing a single JSON value into an instance of the type specified by a generic type parameter.</summary>
  /// <param name="json">The JSON text to parse.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `TValue` is not compatible with the JSON. -or- There is remaining data in the span beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(ReadOnlySpan<char> json, JsonSerializerOptions options = default);

  /// <summary>Parses the text representing a single JSON value into a `TValue`.</summary>
  /// <param name="json">JSON text to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` is `null`. -or- `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `TValue` is not compatible with the JSON. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(ReadOnlySpan<char> json, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Parses the text representing a single JSON value into an instance of the type specified by a generic type parameter.</summary>
  /// <param name="json">The JSON text to parse.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `TValue` is not compatible with the JSON. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(string json, JsonSerializerOptions options = default);

  /// <summary>Parses the text representing a single JSON value into a `TValue`.</summary>
  /// <param name="json">JSON text to parse.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` is `null`. -or- `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `TValue` is not compatible with the JSON. -or- There is remaining data in the string beyond a single JSON value.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(string json, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Converts the `System.Text.Json.JsonDocument` representing a single JSON value into a `TValue`.</summary>
  /// <param name="document">The `System.Text.Json.JsonDocument` to convert.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.ArgumentNullException">`document` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`TValue` is not compatible with the JSON.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(JsonDocument document, JsonSerializerOptions options = default);

  /// <summary>Converts the `System.Text.Json.JsonDocument` representing a single JSON value into a `TValue`.</summary>
  /// <param name="document">The `System.Text.Json.JsonDocument` to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`document` is `null`. -or- `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`TValue` is not compatible with the JSON.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(JsonDocument document, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Converts the `System.Text.Json.JsonElement` representing a single JSON value into a `TValue`.</summary>
  /// <param name="element">The `System.Text.Json.JsonElement` to convert.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`TValue` is not compatible with the JSON.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(JsonElement element, JsonSerializerOptions options = default);

  /// <summary>Converts the `System.Text.Json.JsonElement` representing a single JSON value into a `TValue`.</summary>
  /// <param name="element">The `System.Text.Json.JsonElement` to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`TValue` is not compatible with the JSON.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(JsonElement element, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Converts the `System.Text.Json.Nodes.JsonNode` representing a single JSON value into a `TValue`.</summary>
  /// <param name="node">The `System.Text.Json.Nodes.JsonNode` to convert.</param>
  /// <param name="options">Options to control the behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`TValue` is not compatible with the JSON.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(JsonNode node, JsonSerializerOptions options = default);

  /// <summary>Converts the `System.Text.Json.Nodes.JsonNode` representing a single JSON value into a `TValue`.</summary>
  /// <param name="node">The `System.Text.Json.Nodes.JsonNode` to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`TValue` is not compatible with the JSON.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(JsonNode node, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Reads one JSON value (including objects or arrays) from the provided reader into an instance of the type specified by a generic type parameter.</summary>
  /// <param name="reader">The reader to read the JSON from.</param>
  /// <param name="options">Options to control serializer behavior during reading.</param>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid. -or- `TValue` is not compatible with the JSON. -or- A value could not be read from the reader.</exception>
  /// <exception cref="T:System.ArgumentException">`reader` uses unsupported options.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(ref Utf8JsonReader reader, JsonSerializerOptions options = default);

  /// <summary>Reads one JSON value (including objects or arrays) from the provided reader into a `TValue`.</summary>
  /// <param name="reader">The reader to read.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.Text.Json.JsonException">The JSON is invalid, `TValue` is not compatible with the JSON, or a value could not be read from the reader.</exception>
  /// <exception cref="T:System.ArgumentException">`reader` is using unsupported options.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `TValue` representation of the JSON value.</returns>
  public static TValue Deserialize<TValue>(ref Utf8JsonReader reader, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Stream`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Stream` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not match the type of `jsonTypeInfo`.</exception>
  public static void Serialize(Stream utf8Json, object value, JsonTypeInfo jsonTypeInfo);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Stream`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Stream` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  public static void Serialize(Stream utf8Json, object value, Type inputType, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Stream`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Stream` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json`, `inputType`, or `context` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  public static void Serialize(Stream utf8Json, object value, Type inputType, JsonSerializerContext context);

  /// <summary>Converts the provided value into a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not match the type of `jsonTypeInfo`.</exception>
  /// <returns>A `System.String` representation of the value.</returns>
  public static string Serialize(object value, JsonTypeInfo jsonTypeInfo);

  /// <summary>Converts the value of a specified type into a JSON string.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <returns>The JSON string representation of the value.</returns>
  public static string Serialize(object value, Type inputType, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` or `context` is `null`.</exception>
  /// <returns>A `System.String` representation of the value.</returns>
  public static string Serialize(object value, Type inputType, JsonSerializerContext context);

  /// <summary>Writes one JSON value (including objects or arrays) to the provided writer.</summary>
  /// <param name="writer">The writer to write.</param>
  /// <param name="value">The value to convert and write.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` or `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not match the type of `jsonTypeInfo`.</exception>
  public static void Serialize(Utf8JsonWriter writer, object value, JsonTypeInfo jsonTypeInfo);

  /// <summary>Writes the JSON representation of the specified type to the provided writer.</summary>
  /// <param name="writer">The JSON writer to write to.</param>
  /// <param name="value">The value to convert and write.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="options">Options to control serialization behavior.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`</exception>
  /// <exception cref="T:System.ArgumentNullException">`writer` or `inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  public static void Serialize(Utf8JsonWriter writer, object value, Type inputType, JsonSerializerOptions options = default);

  /// <summary>Writes one JSON value (including objects or arrays) to the provided writer.</summary>
  /// <param name="writer">A JSON writer to write to.</param>
  /// <param name="value">The value to convert and write.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`writer` or `inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  public static void Serialize(Utf8JsonWriter writer, object value, Type inputType, JsonSerializerContext context);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and writes it to the `System.IO.Stream`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Stream` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not match the type of `jsonTypeInfo`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync(Stream utf8Json, object value, JsonTypeInfo jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously converts the value of a specified type to UTF-8 encoded JSON text and writes it to the specified stream.</summary>
  /// <param name="utf8Json">The UTF-8 stream to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="options">Options to control serialization behavior.</param>
  /// <param name="cancellationToken">A token that may be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync(Stream utf8Json, object value, Type inputType, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Stream`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Stream` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json`, `inputType`, or `context` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync(Stream utf8Json, object value, Type inputType, JsonSerializerContext context, CancellationToken cancellationToken = default);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Pipelines.PipeWriter`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Pipelines.PipeWriter` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync<TValue>(PipeWriter utf8Json, TValue value, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously converts a value of a type specified by a generic type parameter to UTF-8 encoded JSON text and writes it to a stream.</summary>
  /// <param name="utf8Json">The UTF-8 stream to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="options">Options to control serialization behavior.</param>
  /// <param name="cancellationToken">A token that may be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync<TValue>(Stream utf8Json, TValue value, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Stream`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Stream` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync<TValue>(Stream utf8Json, TValue value, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Pipelines.PipeWriter`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Pipelines.PipeWriter` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync<TValue>(PipeWriter utf8Json, TValue value, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Pipelines.PipeWriter`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Pipelines.PipeWriter` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not match the type of `jsonTypeInfo`.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync(PipeWriter utf8Json, object value, JsonTypeInfo jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Pipelines.PipeWriter`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Pipelines.PipeWriter` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` or `inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync(PipeWriter utf8Json, object value, Type inputType, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Pipelines.PipeWriter`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Pipelines.PipeWriter` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the write operation.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json`, `inputType`, or `context` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task SerializeAsync(PipeWriter utf8Json, object value, Type inputType, JsonSerializerContext context, CancellationToken cancellationToken = default);

  /// <summary>Call `JsonSerializer.SerializeAsyncEnumerable(utf8Json, value, topLevelValues, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task SerializeAsyncEnumerable<TValue>(Stream utf8Json, IAsyncEnumerable<TValue> value, bool topLevelValues = false, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Call `JsonSerializer.SerializeAsyncEnumerable(utf8Json, value, jsonTypeInfo, topLevelValues, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task SerializeAsyncEnumerable<TValue>(Stream utf8Json, IAsyncEnumerable<TValue> value, JsonTypeInfo<TValue> jsonTypeInfo, bool topLevelValues = false, CancellationToken cancellationToken = default);

  /// <summary>Call `JsonSerializer.SerializeAsyncEnumerable(utf8Json, value, topLevelValues, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task SerializeAsyncEnumerable<TValue>(PipeWriter utf8Json, IAsyncEnumerable<TValue> value, bool topLevelValues = false, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Call `JsonSerializer.SerializeAsyncEnumerable(utf8Json, value, jsonTypeInfo, topLevelValues, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task SerializeAsyncEnumerable<TValue>(PipeWriter utf8Json, IAsyncEnumerable<TValue> value, JsonTypeInfo<TValue> jsonTypeInfo, bool topLevelValues = false, CancellationToken cancellationToken = default);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonDocument`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not match the type of `jsonTypeInfo`.</exception>
  /// <returns>A `System.Text.Json.JsonDocument` representation of the value.</returns>
  public static JsonDocument SerializeToDocument(object value, JsonTypeInfo jsonTypeInfo);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonDocument`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <returns>A `System.Text.Json.JsonDocument` representation of the value.</returns>
  public static JsonDocument SerializeToDocument(object value, Type inputType, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonDocument`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` or `context` is `null`.</exception>
  /// <returns>A `System.Text.Json.JsonDocument` representation of the value.</returns>
  public static JsonDocument SerializeToDocument(object value, Type inputType, JsonSerializerContext context);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonDocument`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `System.Text.Json.JsonDocument` representation of the JSON value.</returns>
  public static JsonDocument SerializeToDocument<TValue>(TValue value, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonDocument`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <returns>A `System.Text.Json.JsonDocument` representation of the value.</returns>
  public static JsonDocument SerializeToDocument<TValue>(TValue value, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonElement`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not match the type of `jsonTypeInfo`.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representation of the value.</returns>
  public static JsonElement SerializeToElement(object value, JsonTypeInfo jsonTypeInfo);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonElement`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representation of the value.</returns>
  public static JsonElement SerializeToElement(object value, Type inputType, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonElement`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` or `context` is `null`.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representation of the value.</returns>
  public static JsonElement SerializeToElement(object value, Type inputType, JsonSerializerContext context);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonElement`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representation of the JSON value.</returns>
  public static JsonElement SerializeToElement<TValue>(TValue value, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.Text.Json.JsonElement`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representation of the value.</returns>
  public static JsonElement SerializeToElement<TValue>(TValue value, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Converts the provided value into a `System.Text.Json.Nodes.JsonNode`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not match the type of `jsonTypeInfo`.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonNode` representation of the value.</returns>
  public static JsonNode SerializeToNode(object value, JsonTypeInfo jsonTypeInfo);

  /// <summary>Converts the provided value into a `System.Text.Json.Nodes.JsonNode`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonNode` representation of the value.</returns>
  public static JsonNode SerializeToNode(object value, Type inputType, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.Text.Json.Nodes.JsonNode`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` or `context` is `null`.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonNode` representation of the value.</returns>
  public static JsonNode SerializeToNode(object value, Type inputType, JsonSerializerContext context);

  /// <summary>Converts the provided value into a `System.Text.Json.Nodes.JsonNode`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonNode` representation of the JSON value.</returns>
  public static JsonNode SerializeToNode<TValue>(TValue value, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.Text.Json.Nodes.JsonNode`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonNode` representation of the value.</returns>
  public static JsonNode SerializeToNode<TValue>(TValue value, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Converts the provided value into a `System.Byte` array.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` does not match the type of `jsonTypeInfo`.</exception>
  /// <returns>A UTF-8 representation of the value.</returns>
  public static byte[] SerializeToUtf8Bytes(object value, JsonTypeInfo jsonTypeInfo);

  /// <summary>Converts a value of the specified type into a JSON string, encoded as UTF-8 bytes.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <returns>A JSON string representation of the value, encoded as UTF-8 bytes.</returns>
  public static byte[] SerializeToUtf8Bytes(object value, Type inputType, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.Byte` array.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="inputType">The type of the `value` to convert.</param>
  /// <param name="context">A metadata provider for serializable types.</param>
  /// <exception cref="T:System.ArgumentException">`inputType` is not compatible with `value`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inputType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `inputType` or its serializable members.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.JsonSerializerContext.GetTypeInfo(System.Type)` method of the provided `context` returns `null` for the type to convert.</exception>
  /// <returns>A UTF-8 representation of the value.</returns>
  public static byte[] SerializeToUtf8Bytes(object value, Type inputType, JsonSerializerContext context);

  /// <summary>Converts the value of a type specified by a generic type parameter into a JSON string, encoded as UTF-8 bytes.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A JSON string representation of the value, encoded as UTF-8 bytes.</returns>
  public static byte[] SerializeToUtf8Bytes<TValue>(TValue value, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.Byte` array.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <returns>A UTF-8 representation of the value.</returns>
  public static byte[] SerializeToUtf8Bytes<TValue>(TValue value, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Stream`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Stream` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="options">Options to control the conversion behavior.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  public static void Serialize<TValue>(Stream utf8Json, TValue value, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value to UTF-8 encoded JSON text and write it to the `System.IO.Stream`.</summary>
  /// <param name="utf8Json">The UTF-8 `System.IO.Stream` to write to.</param>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  public static void Serialize<TValue>(Stream utf8Json, TValue value, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Writes the JSON representation of a type specified by a generic type parameter to the provided writer.</summary>
  /// <param name="writer">A JSON writer to write to.</param>
  /// <param name="value">The value to convert and write.</param>
  /// <param name="options">Options to control serialization behavior.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  public static void Serialize<TValue>(Utf8JsonWriter writer, TValue value, JsonSerializerOptions options = default);

  /// <summary>Writes one JSON value (including objects or arrays) to the provided writer.</summary>
  /// <param name="writer">The writer to write.</param>
  /// <param name="value">The value to convert and write.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` or `jsonTypeInfo` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  public static void Serialize<TValue>(Utf8JsonWriter writer, TValue value, JsonTypeInfo<TValue> jsonTypeInfo);

  /// <summary>Converts the value of a type specified by a generic type parameter into a JSON string.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="options">Options to control serialization behavior.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <returns>A JSON string representation of the value.</returns>
  public static string Serialize<TValue>(TValue value, JsonSerializerOptions options = default);

  /// <summary>Converts the provided value into a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="jsonTypeInfo">Metadata about the type to convert.</param>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `System.Text.Json.Serialization.JsonConverter` for `TValue` or its serializable members.</exception>
  /// <exception cref="T:System.ArgumentNullException">`jsonTypeInfo` is `null`.</exception>
  /// <returns>A `System.String` representation of the value.</returns>
  public static string Serialize<TValue>(TValue value, JsonTypeInfo<TValue> jsonTypeInfo);
}
