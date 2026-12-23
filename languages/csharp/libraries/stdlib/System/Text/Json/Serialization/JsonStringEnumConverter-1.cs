using System.Text.Json.Serialization;

/// <summary>Converter to convert enums to and from strings.</summary>
public class JsonStringEnumConverter<TEnum> : JsonConverterFactory {

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonStringEnumConverter` with the default naming policy and that allows integer values.</summary>
  public JsonStringEnumConverter();

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonStringEnumConverter`.</summary>
  /// <param name="namingPolicy">Optional naming policy for writing enum values.</param>
  /// <param name="allowIntegerValues">`true` to allow undefined enum values. When `true`, if an enum value isn't defined, it outputs as a number rather than a string.</param>
  public JsonStringEnumConverter(JsonNamingPolicy namingPolicy = default, bool allowIntegerValues = true);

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
