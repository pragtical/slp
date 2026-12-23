using System.Text.Json.Serialization;

/// <summary>Converter to convert enums to and from numeric values.</summary>
public class JsonNumberEnumConverter<TEnum> : JsonConverterFactory {

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonNumberEnumConverter`.</summary>
  public JsonNumberEnumConverter();

  /// <summary>When overridden in a derived class, determines whether the converter instance can convert the specified object type.</summary>
  /// <param name="typeToConvert">The type of the object to check whether it can be converted by this converter instance.</param>
  /// <returns>`true` if the instance can convert the specified object type; otherwise, `false`.</returns>
  public bool CanConvert(Type typeToConvert);

  /// <summary>Creates a converter for a specified type.</summary>
  /// <param name="typeToConvert">The type handled by the converter.</param>
  /// <param name="options">The serialization options to use.</param>
  /// <returns>A converter for which `T` is compatible with `typeToConvert`.</returns>
  public JsonConverter CreateConverter(Type typeToConvert, JsonSerializerOptions options);
}
