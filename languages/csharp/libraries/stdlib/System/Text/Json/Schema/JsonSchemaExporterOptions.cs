using System.Text.Json.Schema;

/// <summary>Controls the behavior of the `System.Text.Json.Schema.JsonSchemaExporter` class.</summary>
public class JsonSchemaExporterOptions {

  /// <summary>Gets the default configuration object used by `System.Text.Json.Schema.JsonSchemaExporter`.</summary>
  public static JsonSchemaExporterOptions Default { get; }

  /// <summary>Gets a callback that is invoked for every schema that is generated within the type graph.</summary>
  public Func<JsonSchemaExporterContext,JsonNode,JsonNode> TransformSchemaNode { get; set; }

  /// <summary>Gets a value indicating whether non-nullable schemas should be generated for null oblivious reference types.</summary>
  public bool TreatNullObliviousAsNonNullable { get; set; }

  /// <summary>Call `new JsonSchemaExporterOptions()`.</summary>
  public JsonSchemaExporterOptions();
}
