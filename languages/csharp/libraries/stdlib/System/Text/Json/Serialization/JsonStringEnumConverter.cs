using System.Text.Json.Serialization;

/// <summary>Converts enumeration values to and from strings.</summary>
public class JsonStringEnumConverter : JsonConverterFactory {

  /// <summary>Initializes an instance of the `System.Text.Json.Serialization.JsonStringEnumConverter` class with the default naming policy that allows integer values.</summary>
  public JsonStringEnumConverter();

  /// <summary>Initializes an instance of the `System.Text.Json.Serialization.JsonStringEnumConverter` class with a specified naming policy and a value that indicates whether undefined enumeration values are allowed.</summary>
  /// <param name="namingPolicy">The optional naming policy for writing enum values.</param>
  /// <param name="allowIntegerValues">`true` to allow undefined enum values; otherwise, `false`. When `true`, if an enum value isn't defined, it will output as a number rather than a string.</param>
  public JsonStringEnumConverter(JsonNamingPolicy namingPolicy = default, bool allowIntegerValues = true);

  /// <summary>Determines whether the specified type can be converted to an enum.</summary>
  /// <param name="typeToConvert">The type to be checked.</param>
  /// <returns>`true` if the type can be converted; otherwise, `false`.</returns>
  public bool CanConvert(Type typeToConvert);

  /// <summary>Creates a converter for the specified type.</summary>
  /// <param name="typeToConvert">The type handled by the converter.</param>
  /// <param name="options">The serialization options to use.</param>
  /// <returns>A converter for which `T` is compatible with `typeToConvert`.</returns>
  public JsonConverter CreateConverter(Type typeToConvert, JsonSerializerOptions options);
}
