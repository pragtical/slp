using System.Text.Json.Schema;

/// <summary>Maps .NET types to JSON schema objects using contract metadata from `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instances.</summary>
public class JsonSchemaExporter {

  /// <summary>Generates a JSON schema corresponding to the contract metadata of the specified type.</summary>
  /// <param name="options">The options instance from which to resolve the contract metadata.</param>
  /// <param name="type">The root type for which to generate the JSON schema.</param>
  /// <param name="exporterOptions">The exporterOptions object controlling the schema generation.</param>
  /// <exception cref="T:System.ArgumentNullException">One of the specified parameters is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `options` parameter contains unsupported exporterOptions.</exception>
  /// <returns>A new `System.Text.Json.Nodes.JsonNode` instance defining the JSON schema for `type`.</returns>
  public static JsonNode GetJsonSchemaAsNode(JsonSerializerOptions options, Type type, JsonSchemaExporterOptions exporterOptions = default);

  /// <summary>Generates a JSON schema corresponding to the specified contract metadata.</summary>
  /// <param name="typeInfo">The contract metadata for which to generate the schema.</param>
  /// <param name="exporterOptions">The exporterOptions object controlling the schema generation.</param>
  /// <exception cref="T:System.ArgumentNullException">One of the specified parameters is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `typeInfo` parameter contains unsupported exporterOptions.</exception>
  /// <returns>A new `System.Text.Json.Nodes.JsonNode` instance defining the JSON schema for `typeInfo`.</returns>
  public static JsonNode GetJsonSchemaAsNode(JsonTypeInfo typeInfo, JsonSchemaExporterOptions exporterOptions = default);
}
