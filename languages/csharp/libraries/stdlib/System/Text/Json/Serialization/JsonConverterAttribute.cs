using System.Text.Json.Serialization;

/// <summary>When placed on a property or type, specifies the converter type to use.</summary>
public class JsonConverterAttribute : JsonAttribute {

  /// <summary>Gets the type of the `System.Text.Json.Serialization.JsonConverterAttribute`, or `null` if it was created without a type.</summary>
  /// <returns>The type of the `System.Text.Json.Serialization.JsonConverterAttribute`, or `null` if it was created without a type.</returns>
  public Type ConverterType { get; }

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonConverterAttribute` with the specified converter type.</summary>
  /// <param name="converterType">The type of the converter.</param>
  public JsonConverterAttribute(Type converterType);

  /// <summary>When overridden in a derived class and `System.Text.Json.Serialization.JsonConverterAttribute.ConverterType` is `null`, allows the derived class to create a `System.Text.Json.Serialization.JsonConverter` in order to pass additional state.</summary>
  /// <param name="typeToConvert">The type of the converter.</param>
  /// <returns>The custom converter.</returns>
  public JsonConverter CreateConverter(Type typeToConvert);
}
