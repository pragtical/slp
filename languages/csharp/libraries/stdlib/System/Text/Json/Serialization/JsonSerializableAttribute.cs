using System.Text.Json.Serialization;

/// <summary>Instructs the System.Text.Json source generator to generate source code to help optimize performance when serializing and deserializing instances of the specified type and types in its object graph.</summary>
public class JsonSerializableAttribute : JsonAttribute {

  /// <summary>Gets or sets the mode that indicates what the source generator should generate for the type. If the value is `System.Text.Json.Serialization.JsonSourceGenerationMode.Default`, then the setting specified on `System.Text.Json.Serialization.JsonSourceGenerationOptionsAttribute.GenerationMode` will be used.</summary>
  public JsonSourceGenerationMode GenerationMode { get; set; }

  /// <summary>Gets or sets the name of the property for the generated `System.Text.Json.Serialization.Metadata.JsonTypeInfo` for the type on the generated, derived `System.Text.Json.Serialization.JsonSerializerContext` type.</summary>
  public string TypeInfoPropertyName { get; set; }

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonSerializableAttribute` with the specified type.</summary>
  /// <param name="type">The type to generate source code for.</param>
  public JsonSerializableAttribute(Type type);
}
