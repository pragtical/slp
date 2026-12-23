using System.Text.Json.Serialization;

/// <summary>Instructs the System.Text.Json source generator to assume the specified options will be used at run time via `System.Text.Json.JsonSerializerOptions`.</summary>
public class JsonSourceGenerationOptionsAttribute : JsonAttribute {

  /// <summary>Specifies the default value of `System.Text.Json.JsonSerializerOptions.AllowDuplicateProperties` when set.</summary>
  public bool AllowDuplicateProperties { get; set; }

  /// <summary>Specifies the default value of `System.Text.Json.JsonSerializerOptions.AllowOutOfOrderMetadataProperties` when set.</summary>
  public bool AllowOutOfOrderMetadataProperties { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.AllowTrailingCommas`.</summary>
  public bool AllowTrailingCommas { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.Converters`.</summary>
  public Type[] Converters { get; set; }

  /// <summary>Access the `Type[]` property `JsonSourceGenerationOptionsAttribute.TypeClassifiers`.</summary>
  public Type[] TypeClassifiers { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.DefaultBufferSize`.</summary>
  public int DefaultBufferSize { get; set; }

  /// <summary>Gets or sets the default ignore condition.</summary>
  public JsonIgnoreCondition DefaultIgnoreCondition { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.DictionaryKeyPolicy`.</summary>
  public JsonKnownNamingPolicy DictionaryKeyPolicy { get; set; }

  /// <summary>Gets or sets the source generation mode for types that don't explicitly set the mode with `System.Text.Json.Serialization.JsonSerializableAttribute.GenerationMode`.</summary>
  public JsonSourceGenerationMode GenerationMode { get; set; }

  /// <summary>Gets or sets a value that indicates whether to ignore read-only fields.</summary>
  public bool IgnoreReadOnlyFields { get; set; }

  /// <summary>Gets or sets a value that indicates whether to ignore read-only properties.</summary>
  public bool IgnoreReadOnlyProperties { get; set; }

  /// <summary>Gets or sets a value that indicates whether to include fields for serialization and deserialization.</summary>
  public bool IncludeFields { get; set; }

  /// <summary>Access the `bool` property `JsonSourceGenerationOptionsAttribute.InferClosedTypePolymorphism`.</summary>
  public bool InferClosedTypePolymorphism { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.MaxDepth`.</summary>
  public int MaxDepth { get; set; }

  /// <summary>Specifies the default value of `System.Text.Json.JsonSerializerOptions.NewLine` when set.</summary>
  public string NewLine { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.NumberHandling`.</summary>
  public JsonNumberHandling NumberHandling { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.PreferredObjectCreationHandling`.</summary>
  public JsonObjectCreationHandling PreferredObjectCreationHandling { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.PropertyNameCaseInsensitive`.</summary>
  public bool PropertyNameCaseInsensitive { get; set; }

  /// <summary>Gets or sets a built-in naming policy to convert JSON property names with.</summary>
  public JsonKnownNamingPolicy PropertyNamingPolicy { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.ReadCommentHandling`.</summary>
  public JsonCommentHandling ReadCommentHandling { get; set; }

  /// <summary>Specifies the default value of `System.Text.Json.JsonSerializerOptions.ReferenceHandler` when set.</summary>
  public JsonKnownReferenceHandler ReferenceHandler { get; set; }

  /// <summary>Specifies the default value of `System.Text.Json.JsonSerializerOptions.RespectNullableAnnotations` when set.</summary>
  public bool RespectNullableAnnotations { get; set; }

  /// <summary>Specifies the default value of `System.Text.Json.JsonSerializerOptions.RespectRequiredConstructorParameters` when set.</summary>
  public bool RespectRequiredConstructorParameters { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.UnknownTypeHandling`.</summary>
  public JsonUnknownTypeHandling UnknownTypeHandling { get; set; }

  /// <summary>Gets or sets the default value of `System.Text.Json.JsonSerializerOptions.UnmappedMemberHandling`.</summary>
  public JsonUnmappedMemberHandling UnmappedMemberHandling { get; set; }

  /// <summary>Gets or sets a value that indicates whether the source generator defaults to `System.Text.Json.Serialization.JsonStringEnumConverter` instead of numeric serialization for all enum types encountered in its type graph.</summary>
  public bool UseStringEnumConverter { get; set; }

  /// <summary>Gets or sets a value that indicates whether JSON output is pretty-printed.</summary>
  public bool WriteIndented { get; set; }

  /// <summary>Specifies the default value of `System.Text.Json.JsonSerializerOptions.IndentCharacter` when set.</summary>
  public char IndentCharacter { get; set; }

  /// <summary>Specifies the default value of `System.Text.Json.JsonSerializerOptions.IndentCharacter` when set.</summary>
  public int IndentSize { get; set; }

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonSourceGenerationOptionsAttribute`.</summary>
  public JsonSourceGenerationOptionsAttribute();

  /// <summary>Constructs a new `System.Text.Json.Serialization.JsonSourceGenerationOptionsAttribute` instance with a predefined set of options determined by the specified `System.Text.Json.JsonSerializerDefaults`.</summary>
  /// <param name="defaults">The `System.Text.Json.JsonSerializerDefaults` to reason about.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`defaults` is invalid.</exception>
  public JsonSourceGenerationOptionsAttribute(JsonSerializerDefaults defaults);
}
