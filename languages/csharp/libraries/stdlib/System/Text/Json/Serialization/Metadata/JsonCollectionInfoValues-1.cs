using System.Text.Json.Serialization.Metadata;

/// <summary>Provides serialization metadata about a collection type.</summary>
public class JsonCollectionInfoValues<TCollection> {

  /// <summary>A `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance representing the element type.</summary>
  public JsonTypeInfo ElementInfo { get; set; }

  /// <summary>If a dictionary type, the `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance representing the key type.</summary>
  public JsonTypeInfo KeyInfo { get; set; }

  /// <summary>The `System.Text.Json.Serialization.JsonNumberHandling` option to apply to number collection elements.</summary>
  public JsonNumberHandling NumberHandling { get; set; }

  /// <summary>A `System.Func` to create an instance of the collection when deserializing.</summary>
  public Func<TCollection> ObjectCreator { get; set; }

  /// <summary>Access the `JsonPolymorphismOptions` property `JsonCollectionInfoValues.PolymorphismOptions`.</summary>
  public JsonPolymorphismOptions PolymorphismOptions { get; set; }

  /// <summary>An optimized serialization implementation assuming pre-determined `System.Text.Json.Serialization.JsonSourceGenerationOptionsAttribute` defaults.</summary>
  public Action<Utf8JsonWriter,TCollection> SerializeHandler { get; set; }

  /// <summary>Access the `JsonTypeClassifierFactory` property `JsonCollectionInfoValues.TypeClassifierFactory`.</summary>
  public JsonTypeClassifierFactory TypeClassifierFactory { get; set; }

  /// <summary>Call `new JsonCollectionInfoValues()`.</summary>
  public JsonCollectionInfoValues();
}
