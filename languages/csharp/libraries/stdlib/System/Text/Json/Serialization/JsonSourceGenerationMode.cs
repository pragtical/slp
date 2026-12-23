using System.Text.Json.Serialization;

/// <summary>The generation mode for the System.Text.Json source generator.</summary>
public enum JsonSourceGenerationMode {

  /// <summary>When specified on `System.Text.Json.Serialization.JsonSourceGenerationOptionsAttribute.GenerationMode`, indicates that both type-metadata initialization logic and optimized serialization logic should be generated for all types. When specified on `System.Text.Json.Serialization.JsonSerializableAttribute.GenerationMode`, indicates that the setting on `System.Text.Json.Serialization.JsonSourceGenerationOptionsAttribute.GenerationMode` should be used.</summary>
  Default,

  /// <summary>Instructs the JSON source generator to generate type-metadata initialization logic.</summary>
  Metadata,

  /// <summary>Instructs the JSON source generator to generate optimized serialization logic.</summary>
  Serialization,
}
