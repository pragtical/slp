using System.Text.Json.Nodes;

/// <summary>The base class that represents a single node within a mutable JSON document.</summary>
public class JsonNode {

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or `index` is greater than the number of properties.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Text.Json.Nodes.JsonNode` is not a `System.Text.Json.Nodes.JsonArray`.</exception>
  public JsonNode Item { get; set; }

  /// <summary>Gets or sets the element with the specified property name. If the property is not found, `null` is returned.</summary>
  /// <param name="propertyName">The name of the property to return.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Text.Json.Nodes.JsonNode` is not a `System.Text.Json.Nodes.JsonObject`.</exception>
  public JsonNode Item { get; set; }

  /// <summary>Gets the options to control the behavior.</summary>
  public Nullable<JsonNodeOptions> Options { get; }

  /// <summary>Gets the parent `System.Text.Json.Nodes.JsonNode`. If there is no parent, `null` is returned. A parent can either be a `System.Text.Json.Nodes.JsonObject` or a `System.Text.Json.Nodes.JsonArray`.</summary>
  public JsonNode Parent { get; }

  /// <summary>Gets the root `System.Text.Json.Nodes.JsonNode`.</summary>
  public JsonNode Root { get; }

  /// <summary>Casts to the derived `System.Text.Json.Nodes.JsonArray` type.</summary>
  /// <exception cref="T:System.InvalidOperationException">The node is not a `System.Text.Json.Nodes.JsonArray`.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonArray`.</returns>
  public JsonArray AsArray();

  /// <summary>Casts to the derived `System.Text.Json.Nodes.JsonObject` type.</summary>
  /// <exception cref="T:System.InvalidOperationException">The node is not a `System.Text.Json.Nodes.JsonObject`.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonObject`.</returns>
  public JsonObject AsObject();

  /// <summary>Casts to the derived `System.Text.Json.Nodes.JsonValue` type.</summary>
  /// <exception cref="T:System.InvalidOperationException">The node is not a `System.Text.Json.Nodes.JsonValue`.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonValue`.</returns>
  public JsonValue AsValue();

  /// <summary>Creates a new instance of the `System.Text.Json.Nodes.JsonNode` class. All child nodes are recursively cloned.</summary>
  /// <returns>A new cloned instance of the current node.</returns>
  public JsonNode DeepClone();

  /// <summary>Compares the values of two nodes, including the values of all descendant nodes.</summary>
  /// <param name="node1">The `System.Text.Json.Nodes.JsonNode` to compare.</param>
  /// <param name="node2">The `System.Text.Json.Nodes.JsonNode` to compare.</param>
  /// <returns>`true` if the tokens are equal; otherwise `false`.</returns>
  public static bool DeepEquals(JsonNode node1, JsonNode node2);

  /// <summary>Returns the index of the current node from the parent `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current parent is not a `System.Text.Json.Nodes.JsonArray`.</exception>
  /// <returns>The index of the current node.</returns>
  public int GetElementIndex();

  /// <summary>Gets the JSON path.</summary>
  /// <returns>The JSON Path value.</returns>
  public string GetPath();

  /// <summary>Returns the property name of the current node from the parent object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current parent is not a `System.Text.Json.Nodes.JsonObject`.</exception>
  /// <returns>The property name of the current node.</returns>
  public string GetPropertyName();

  /// <summary>Returns the `System.Text.Json.JsonValueKind` of the current instance.</summary>
  /// <returns>The json value kind of the current instance.</returns>
  public JsonValueKind GetValueKind();

  /// <summary>Gets the value for the current `System.Text.Json.Nodes.JsonValue`.</summary>
  /// <exception cref="T:System.FormatException">The current `System.Text.Json.Nodes.JsonNode` cannot be represented as a {TValue}.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Text.Json.Nodes.JsonNode` is not a `System.Text.Json.Nodes.JsonValue` or is not compatible with {TValue}.</exception>
  /// <returns>A value converted from the `System.Text.Json.Nodes.JsonValue` instance.</returns>
  public T GetValue<T>();

  /// <summary>Parses a `System.IO.Stream` as UTF-8-encoded data representing a single JSON value into a `System.Text.Json.Nodes.JsonNode`. The Stream will be read to completion.</summary>
  /// <param name="utf8Json">JSON text to parse.</param>
  /// <param name="nodeOptions">Options to control the node behavior after parsing.</param>
  /// <param name="documentOptions">Options to control the document behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`utf8Json` does not represent a valid single JSON value.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonNode` representation of the JSON value, or null if the input represents the null JSON value.</returns>
  public static JsonNode Parse(Stream utf8Json, Nullable<JsonNodeOptions> nodeOptions = default, JsonDocumentOptions documentOptions = default);

  /// <summary>Parses text representing a single JSON value.</summary>
  /// <param name="utf8Json">JSON text to parse.</param>
  /// <param name="nodeOptions">Options to control the node behavior after parsing.</param>
  /// <param name="documentOptions">Options to control the document behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`utf8Json` does not represent a valid single JSON value.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonNode` representation of the JSON value, or null if the input represents the null JSON value.</returns>
  public static JsonNode Parse(ReadOnlySpan<byte> utf8Json, Nullable<JsonNodeOptions> nodeOptions = default, JsonDocumentOptions documentOptions = default);

  /// <summary>Parses text representing a single JSON value.</summary>
  /// <param name="json">JSON text to parse.</param>
  /// <param name="nodeOptions">Options to control the node behavior after parsing.</param>
  /// <param name="documentOptions">Options to control the document behavior during parsing.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`json` does not represent a valid single JSON value.</exception>
  /// <returns>A `System.Text.Json.Nodes.JsonNode` representation of the JSON value, or null if the input represents the null JSON value.</returns>
  public static JsonNode Parse(string json, Nullable<JsonNodeOptions> nodeOptions = default, JsonDocumentOptions documentOptions = default);

  /// <summary>Parses one JSON value (including objects or arrays) from the provided reader.</summary>
  /// <param name="reader">The reader to read.</param>
  /// <param name="nodeOptions">Options to control the behavior.</param>
  /// <exception cref="T:System.ArgumentException">`reader` is using unsupported options.</exception>
  /// <exception cref="T:System.ArgumentException">The current `reader` token does not start or represent a value.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">A value could not be read from the reader.</exception>
  /// <returns>The `System.Text.Json.Nodes.JsonNode` from the reader, or null if the input represents the null JSON value.</returns>
  public static JsonNode Parse(ref Utf8JsonReader reader, Nullable<JsonNodeOptions> nodeOptions = default);

  /// <summary>Parses a `System.IO.Stream` as UTF-8 encoded data representing a single JSON value into a `System.Text.Json.Nodes.JsonNode`. The stream will be read to completion.</summary>
  /// <param name="utf8Json">The JSON text to parse.</param>
  /// <param name="nodeOptions">Options to control the node behavior after parsing.</param>
  /// <param name="documentOptions">Options to control the document behavior during parsing.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`utf8Json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` to produce either a `System.Text.Json.Nodes.JsonNode` representation of the JSON value, or null if the input represents the null JSON value.</returns>
  public static Task<JsonNode> ParseAsync(Stream utf8Json, Nullable<JsonNodeOptions> nodeOptions = default, JsonDocumentOptions documentOptions = default, CancellationToken cancellationToken = default);

  /// <summary>Replaces this node with a new value.</summary>
  /// <param name="value">The value that replaces this node.</param>
  public void ReplaceWith<T>(T value);

  /// <summary>Converts the current instance to a string in JSON format.</summary>
  /// <param name="options">Options to control the serialization behavior.</param>
  /// <returns>The JSON representation of the current instance.</returns>
  public string ToJsonString(JsonSerializerOptions options = default);

  /// <summary>Gets a string representation for the current value appropriate to the node type.</summary>
  /// <returns>A string representation for the current value appropriate to the node type.</returns>
  public string ToString();

  /// <summary>Writes the `System.Text.Json.Nodes.JsonNode` into the provided `System.Text.Json.Utf8JsonWriter` as JSON.</summary>
  /// <param name="writer">The `System.Text.Json.Utf8JsonWriter`.</param>
  /// <param name="options">Options to control the serialization behavior.</param>
  /// <exception cref="T:System.ArgumentNullException">The `writer` parameter is `null`.</exception>
  public void WriteTo(Utf8JsonWriter writer, JsonSerializerOptions options = default);
}
