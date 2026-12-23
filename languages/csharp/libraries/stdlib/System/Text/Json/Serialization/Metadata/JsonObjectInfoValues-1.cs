using System.Text.Json.Serialization.Metadata;

/// <summary>Provides serialization metadata about an object type with constructors, properties, and fields.</summary>
public class JsonObjectInfoValues<T> {

  /// <summary>Provides a delayed attribute provider corresponding to the deserialization constructor.</summary>
  public Func<ICustomAttributeProvider> ConstructorAttributeProviderFactory { get; set; }

  /// <summary>Provides a mechanism to initialize metadata for a parameterized constructor of the class or struct to be used when deserializing.</summary>
  public Func<JsonParameterInfoValues[]> ConstructorParameterMetadataInitializer { get; set; }

  /// <summary>Gets or sets an object that specifies how number properties and fields should be processed when serializing and deserializing.</summary>
  public JsonNumberHandling NumberHandling { get; set; }

  /// <summary>Gets or sets a mechanism to create an instance of the class or struct using a parameterless constructor during deserialization.</summary>
  public Func<T> ObjectCreator { get; set; }

  /// <summary>Gets or sets a mechanism to create an instance of the class or struct using a parameterized constructor during deserialization.</summary>
  public Func<object[],T> ObjectWithParameterizedConstructorCreator { get; set; }

  /// <summary>Access the `JsonPolymorphismOptions` property `JsonObjectInfoValues.PolymorphismOptions`.</summary>
  public JsonPolymorphismOptions PolymorphismOptions { get; set; }

  /// <summary>Gets or sets a mechanism to initialize metadata for properties and fields of the class or struct.</summary>
  public Func<JsonSerializerContext,JsonPropertyInfo[]> PropertyMetadataInitializer { get; set; }

  /// <summary>Gets or sets a serialization implementation for instances of the class or struct that assumes options specified by `System.Text.Json.Serialization.JsonSourceGenerationOptionsAttribute`.</summary>
  public Action<Utf8JsonWriter,T> SerializeHandler { get; set; }

  /// <summary>Access the `JsonTypeClassifierFactory` property `JsonObjectInfoValues.TypeClassifierFactory`.</summary>
  public JsonTypeClassifierFactory TypeClassifierFactory { get; set; }

  /// <summary>Call `new JsonObjectInfoValues()`.</summary>
  public JsonObjectInfoValues();
}
