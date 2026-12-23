using System.Text.Json.Schema;

/// <summary>Defines the context in which a JSON schema within a type graph is being generated.</summary>
public struct JsonSchemaExporterContext {

  /// <summary>Gets the type info for the polymorphic base type if generated as a derived type.</summary>
  public JsonTypeInfo BaseTypeInfo { get; }

  /// <summary>Gets the `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` if the schema is being generated for a property.</summary>
  public JsonPropertyInfo PropertyInfo { get; }

  /// <summary>Gets the path to the schema document currently being generated.</summary>
  public ReadOnlySpan<string> Path { get; }

  /// <summary>Gets the `System.Text.Json.Serialization.Metadata.JsonTypeInfo` for the type being processed.</summary>
  public JsonTypeInfo TypeInfo { get; }
}
