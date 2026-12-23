using System.Text.Json;

/// <summary>Provides options to be used with `System.Text.Json.JsonSerializer`.</summary>
public class JsonSerializerOptions {

  /// <summary>Gets or sets a value that indicates whether duplicate property names are allowed when deserializing JSON objects.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  /// <returns>`true` if duplicate property names are allowed when deserializing JSON objects. The default is `true`.</returns>
  public bool AllowDuplicateProperties { get; set; }

  /// <summary>Gets or sets a value that indicates whether JSON metadata properties can be specified after regular properties in a deserialized JSON object.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  /// <returns>`true` if JSON metadata properties, such as \$id and \$type, aren't required to be specified at the very start of the deserialized JSON object; `false` if JSON metadata properties must be specified before regular properties.</returns>
  public bool AllowOutOfOrderMetadataProperties { get; set; }

  /// <summary>Get or sets a value that indicates whether an extra comma at the end of a list of JSON values in an object or array is allowed (and ignored) within the JSON payload being deserialized.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property was set after serialization or deserialization has occurred.</exception>
  /// <returns>`true` if an extra comma at the end of a list of JSON values in an object or array is allowed (and ignored); `false` otherwise.</returns>
  public bool AllowTrailingCommas { get; set; }

  /// <summary>Gets the list of user-defined converters that were registered.</summary>
  /// <returns>The list of custom converters.</returns>
  public IList<JsonConverter> Converters { get; }

  /// <summary>Gets a read-only, singleton instance of `System.Text.Json.JsonSerializerOptions` that uses the default configuration.</summary>
  public static JsonSerializerOptions Default { get; }

  /// <summary>Gets a read-only, singleton instance of `System.Text.Json.JsonSerializerOptions` that uses the web configuration.</summary>
  public static JsonSerializerOptions Web { get; }

  /// <summary>Gets or sets the default buffer size, in bytes, to use when creating temporary buffers.</summary>
  /// <exception cref="T:System.ArgumentException">The buffer size is less than 1.</exception>
  /// <exception cref="T:System.InvalidOperationException">This property was set after serialization or deserialization has occurred.</exception>
  /// <returns>The default buffer size in bytes.</returns>
  public int DefaultBufferSize { get; set; }

  /// <summary>Gets or sets a value that determines when properties with default values are ignored during serialization or deserialization. The default value is `System.Text.Json.Serialization.JsonIgnoreCondition.Never`.</summary>
  /// <exception cref="T:System.ArgumentException">This property is set to `System.Text.Json.Serialization.JsonIgnoreCondition.Always`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred. -or- `System.Text.Json.JsonSerializerOptions.IgnoreNullValues` has been set to `true`. These properties cannot be used together.</exception>
  public JsonIgnoreCondition DefaultIgnoreCondition { get; set; }

  /// <summary>Gets or sets the policy used to convert a `System.Collections.IDictionary` key's name to another format, such as camel-casing.</summary>
  /// <returns>The policy used to convert a `System.Collections.IDictionary` key's name to another format.</returns>
  public JsonNamingPolicy DictionaryKeyPolicy { get; set; }

  /// <summary>Gets or sets the encoder to use when escaping strings, or `null` to use the default encoder.</summary>
  /// <returns>The JavaScript character encoding.</returns>
  public JavaScriptEncoder Encoder { get; set; }

  /// <summary>Gets or sets a value that indicates whether `null` values are ignored during serialization and deserialization. The default value is `false`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property was set after serialization or deserialization has occurred. -or- `System.Text.Json.JsonSerializerOptions.DefaultIgnoreCondition` has been set to a non-default value. These properties cannot be used together.</exception>
  /// <returns>`true` if null values are ignored during serialization and deserialization; otherwise, `false`.</returns>
  public bool IgnoreNullValues { get; set; }

  /// <summary>Gets or sets a value that indicates whether read-only fields are ignored during serialization. A field is read-only if it is marked with the `readonly` keyword. The default value is `false`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  /// <returns>`true` if read-only fields are ignored during serialization; `false` otherwise.</returns>
  public bool IgnoreReadOnlyFields { get; set; }

  /// <summary>Gets or sets a value that indicates whether read-only properties are ignored during serialization. The default value is `false`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property was set after serialization or deserialization has occurred.</exception>
  /// <returns>`true` if read-only properties are ignored during serialization; otherwise, `false`.</returns>
  public bool IgnoreReadOnlyProperties { get; set; }

  /// <summary>Gets or sets a value that indicates whether fields are handled during serialization and deserialization. The default value is `false`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  /// <returns>`true` if public fields are included during serialization; otherwise, `false`.</returns>
  public bool IncludeFields { get; set; }

  /// <summary>Access the `bool` property `JsonSerializerOptions.InferClosedTypePolymorphism`.</summary>
  public bool InferClosedTypePolymorphism { get; set; }

  /// <summary>Gets a value that indicates whether the current instance has been locked for user modification.</summary>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the maximum depth allowed when serializing or deserializing JSON, with the default value of 0 indicating a maximum depth of 64.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property was set after serialization or deserialization has occurred.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The max depth is set to a negative value.</exception>
  /// <returns>The maximum depth allowed when serializing or deserializing JSON.</returns>
  public int MaxDepth { get; set; }

  /// <summary>Gets or sets the new line string to use when `System.Text.Json.JsonSerializerOptions.WriteIndented` is `true`. The default is the value of `System.Environment.NewLine`.</summary>
  /// <exception cref="T:System.ArgumentNullException">Thrown when the new line string is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Thrown when the new line string is not `\n` or `\r\n`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  public string NewLine { get; set; }

  /// <summary>Gets or sets an object that specifies how number types should be handled when serializing or deserializing.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  public JsonNumberHandling NumberHandling { get; set; }

  /// <summary>Gets or sets the preferred object creation handling for properties when deserializing JSON.</summary>
  /// <returns>When set to `System.Text.Json.Serialization.JsonObjectCreationHandling.Populate`, all properties that are capable of reusing the existing instance will be populated.</returns>
  public JsonObjectCreationHandling PreferredObjectCreationHandling { get; set; }

  /// <summary>Gets or sets a value that indicates whether a property's name uses a case-insensitive comparison during deserialization. The default value is `false`.</summary>
  /// <returns>`true` if property names are compared case-insensitively; otherwise, `false`.</returns>
  public bool PropertyNameCaseInsensitive { get; set; }

  /// <summary>Gets or sets a value that specifies the policy used to convert a property's name on an object to another format, such as camel-casing, or `null` to leave property names unchanged.</summary>
  /// <returns>A property naming policy, or `null` to leave property names unchanged.</returns>
  public JsonNamingPolicy PropertyNamingPolicy { get; set; }

  /// <summary>Gets or sets a value that defines how comments are handled during deserialization.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property was set after serialization or deserialization has occurred.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The comment handling enum is set to a value that is not supported (or not within the `System.Text.Json.JsonCommentHandling` enum range).</exception>
  /// <returns>A value that indicates whether comments are allowed, disallowed, or skipped.</returns>
  public JsonCommentHandling ReadCommentHandling { get; set; }

  /// <summary>Gets or sets an object that specifies how object references are handled when reading and writing JSON.</summary>
  public ReferenceHandler ReferenceHandler { get; set; }

  /// <summary>Gets or sets a value that indicates whether nullability annotations should be respected during serialization and deserialization.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  public bool RespectNullableAnnotations { get; set; }

  /// <summary>Gets or sets a value that indicates whether non-optional constructor parameters should be specified during deserialization.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  public bool RespectRequiredConstructorParameters { get; set; }

  /// <summary>Gets a read-only, singleton instance of `System.Text.Json.JsonSerializerOptions` that uses the strict configuration.</summary>
  public static JsonSerializerOptions Strict { get; }

  /// <summary>Gets or sets the `System.Text.Json.Serialization.Metadata.JsonTypeInfo` contract resolver used by this instance.</summary>
  /// <exception cref="T:System.InvalidOperationException">The property is set after serialization or deserialization has occurred.</exception>
  public IJsonTypeInfoResolver TypeInfoResolver { get; set; }

  /// <summary>Gets the list of chained `System.Text.Json.Serialization.Metadata.JsonTypeInfo` contract resolvers used by this instance.</summary>
  public IList<IJsonTypeInfoResolver> TypeInfoResolverChain { get; }

  /// <summary>Access the `IList&lt;JsonTypeClassifierFactory&gt;` property `JsonSerializerOptions.TypeClassifiers`.</summary>
  public IList<JsonTypeClassifierFactory> TypeClassifiers { get; }

  /// <summary>Gets or sets an object that specifies how deserializing a type declared as an `System.Object` is handled during deserialization.</summary>
  public JsonUnknownTypeHandling UnknownTypeHandling { get; set; }

  /// <summary>Gets or sets an object that specifies how `System.Text.Json.JsonSerializer` handles JSON properties that cannot be mapped to a specific .NET member when deserializing object types.</summary>
  public JsonUnmappedMemberHandling UnmappedMemberHandling { get; set; }

  /// <summary>Gets or sets a value that indicates whether JSON should use pretty printing. By default, JSON is serialized without any extra white space.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property was set after serialization or deserialization has occurred.</exception>
  /// <returns>`true` if JSON is pretty printed on serialization; otherwise, `false`. The default is `false`.</returns>
  public bool WriteIndented { get; set; }

  /// <summary>Defines the indentation character being used when `System.Text.Json.JsonSerializerOptions.WriteIndented` is enabled. Defaults to the space character.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` contains an invalid character.</exception>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  public char IndentCharacter { get; set; }

  /// <summary>Defines the indentation size being used when `System.Text.Json.JsonSerializerOptions.WriteIndented` is enabled. Defaults to two.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is out of the allowed range.</exception>
  /// <exception cref="T:System.InvalidOperationException">This property is set after serialization or deserialization has occurred.</exception>
  public int IndentSize { get; set; }

  /// <summary>Initializes a new instance of the `System.Text.Json.JsonSerializerOptions` class.</summary>
  public JsonSerializerOptions();

  /// <summary>Constructs a new `System.Text.Json.JsonSerializerOptions` instance with a predefined set of options determined by the specified `System.Text.Json.JsonSerializerDefaults`.</summary>
  /// <param name="defaults">The `System.Text.Json.JsonSerializerDefaults` to reason about.</param>
  public JsonSerializerOptions(JsonSerializerDefaults defaults);

  /// <summary>Copies the options from a `System.Text.Json.JsonSerializerOptions` instance to a new instance.</summary>
  /// <param name="options">The options instance to copy options from.</param>
  /// <exception cref="T:System.ArgumentNullException">`options` is `null`.</exception>
  public JsonSerializerOptions(JsonSerializerOptions options);

  /// <summary>Appends a new `System.Text.Json.Serialization.JsonSerializerContext` to the metadata resolution of the current `System.Text.Json.JsonSerializerOptions` instance.</summary>
  public void AddContext<TContext>();

  /// <summary>Returns the converter for the specified type.</summary>
  /// <param name="typeToConvert">The type to return a converter for.</param>
  /// <exception cref="T:System.InvalidOperationException">The configured `stem.Text.Json.Serialization.JsonConverter` for `typeToConvert` returned an invalid converter.</exception>
  /// <exception cref="T:System.NotSupportedException">There is no compatible `stem.Text.Json.Serialization.JsonConverter` for `typeToConvert` or its serializable members.</exception>
  /// <returns>The first converter that supports the given type.</returns>
  public JsonConverter GetConverter(Type typeToConvert);

  /// <summary>Gets the `System.Text.Json.Serialization.Metadata.JsonTypeInfo` contract metadata resolved by the current `System.Text.Json.JsonSerializerOptions` instance.</summary>
  /// <param name="type">The type to resolve contract metadata for.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not valid for serialization.</exception>
  /// <returns>The contract metadata resolved for `type`.</returns>
  public JsonTypeInfo GetTypeInfo(Type type);

  /// <summary>Call `GetTypeInfo()` to obtain a `JsonTypeInfo&lt;T&gt;` value.</summary>
  public JsonTypeInfo<T> GetTypeInfo<T>();

  /// <summary>Marks the current instance as read-only to prevent any further user modification.</summary>
  /// <exception cref="T:System.InvalidOperationException">The instance does not specify a `System.Text.Json.JsonSerializerOptions.TypeInfoResolver` setting.</exception>
  public void MakeReadOnly();

  /// <summary>Marks the current instance as read-only preventing any further user modification.</summary>
  /// <param name="populateMissingResolver">Populates unconfigured `System.Text.Json.JsonSerializerOptions.TypeInfoResolver` properties with the reflection-based default.</param>
  /// <exception cref="T:System.InvalidOperationException">The instance does not specify a `System.Text.Json.JsonSerializerOptions.TypeInfoResolver` setting. Thrown when `populateMissingResolver` is `false`. -or- The `System.Text.Json.JsonSerializer.IsReflectionEnabledByDefault` feature switch has been turned off.</exception>
  public void MakeReadOnly(bool populateMissingResolver);

  /// <summary>Tries to get the `System.Text.Json.Serialization.Metadata.JsonTypeInfo` contract metadata resolved by the current `System.Text.Json.JsonSerializerOptions` instance.</summary>
  /// <param name="type">The type to resolve contract metadata for.</param>
  /// <param name="typeInfo">When this method returns, contains the resolved contract metadata, or `null` if the contract could not be resolved.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not valid for serialization.</exception>
  /// <returns>`true` if a contract for `type` was found, or `false` otherwise.</returns>
  public bool TryGetTypeInfo(Type type, out JsonTypeInfo typeInfo);

  /// <summary>Call `TryGetTypeInfo(typeInfo)` to obtain a `bool` value.</summary>
  public bool TryGetTypeInfo<T>(out JsonTypeInfo<T> typeInfo);
}
