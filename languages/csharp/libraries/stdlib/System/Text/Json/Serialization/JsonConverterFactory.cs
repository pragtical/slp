using System.Text.Json.Serialization;

/// <summary>Supports converting several types by using a factory pattern.</summary>
public class JsonConverterFactory : JsonConverter {

  /// <summary>Gets the type being converted by the current converter instance.</summary>
  public Type Type { get; }

  /// <summary>Creates a converter for a specified type.</summary>
  /// <param name="typeToConvert">The type handled by the converter.</param>
  /// <param name="options">The serialization options to use.</param>
  /// <returns>A converter for which `T` is compatible with `typeToConvert`.</returns>
  public JsonConverter CreateConverter(Type typeToConvert, JsonSerializerOptions options);
}
