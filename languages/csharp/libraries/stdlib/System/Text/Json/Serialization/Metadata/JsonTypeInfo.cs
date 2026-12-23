using System.Text.Json.Serialization.Metadata;

/// <summary>Provides JSON serialization-related metadata about a type.</summary>
public class JsonTypeInfo {

  /// <summary>Gets the `System.Text.Json.Serialization.JsonConverter` associated with the current type.</summary>
  public JsonConverter Converter { get; }

  /// <summary>Gets or sets a parameterless factory to be used on deserialization.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification. -or- A parameterless factory is not supported for the current metadata `System.Text.Json.Serialization.Metadata.JsonTypeInfo.Kind`.</exception>
  public Func<object> CreateObject { get; set; }

  /// <summary>Gets or sets an attribute provider corresponding to the deserialization constructor.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance has been locked for further modification.</exception>
  public ICustomAttributeProvider ConstructorAttributeProvider { get; }

  /// <summary>Gets the element type corresponding to an enumerable, dictionary or optional type.</summary>
  public Type ElementType { get; }

  /// <summary>Gets a value that indicates whether the current instance has been locked for modification.</summary>
  public bool IsReadOnly { get; }

  /// <summary>Gets the key type corresponding to a dictionary type.</summary>
  public Type KeyType { get; }

  /// <summary>Gets a value that describes the kind of contract metadata that the current instance specifies.</summary>
  public JsonTypeInfoKind Kind { get; }

  /// <summary>Gets or sets the type-level `System.Text.Json.JsonSerializerOptions.NumberHandling` override.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An invalid `System.Text.Json.Serialization.JsonNumberHandling` value was specified.</exception>
  public Nullable<JsonNumberHandling> NumberHandling { get; set; }

  /// <summary>Gets or sets a callback to be invoked after deserialization occurs.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification. -or- Serialization callbacks are only supported for `System.Text.Json.Serialization.Metadata.JsonTypeInfoKind.Object` metadata.</exception>
  public Action<object> OnDeserialized { get; set; }

  /// <summary>Gets or sets a callback to be invoked before deserialization occurs.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification. -or- Serialization callbacks are only supported for `System.Text.Json.Serialization.Metadata.JsonTypeInfoKind.Object` metadata.</exception>
  public Action<object> OnDeserializing { get; set; }

  /// <summary>Gets or sets a callback to be invoked after serialization occurs.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification. -or- Serialization callbacks are only supported for `System.Text.Json.Serialization.Metadata.JsonTypeInfoKind.Object` metadata.</exception>
  public Action<object> OnSerialized { get; set; }

  /// <summary>Gets or sets a callback to be invoked before serialization occurs.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification. -or- Serialization callbacks are only supported for `System.Text.Json.Serialization.Metadata.JsonTypeInfoKind.Object` metadata.</exception>
  public Action<object> OnSerializing { get; set; }

  /// <summary>Gets the `System.Text.Json.JsonSerializerOptions` value associated with the current `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance.</summary>
  public JsonSerializerOptions Options { get; }

  /// <summary>Gets or sets the `System.Text.Json.Serialization.Metadata.IJsonTypeInfoResolver` from which this metadata instance originated.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification.</exception>
  public IJsonTypeInfoResolver OriginatingResolver { get; set; }

  /// <summary>Gets or sets a configuration object specifying polymorphism metadata.</summary>
  /// <exception cref="T:System.ArgumentException">`value` has been associated with a different `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification. -or- Polymorphic serialization is not supported for the current metadata `System.Text.Json.Serialization.Metadata.JsonTypeInfo.Kind`.</exception>
  public JsonPolymorphismOptions PolymorphismOptions { get; set; }

  /// <summary>Gets or sets the preferred `System.Text.Json.Serialization.JsonObjectCreationHandling` value for properties contained in the type.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification. -or- Unmapped member handling is only supported for `System.Text.Json.Serialization.Metadata.JsonTypeInfoKind.Object`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Specified an invalid `System.Text.Json.Serialization.JsonObjectCreationHandling` value.</exception>
  public Nullable<JsonObjectCreationHandling> PreferredPropertyObjectCreationHandling { get; set; }

  /// <summary>Gets the list of `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` metadata corresponding to the current type.</summary>
  public IList<JsonPropertyInfo> Properties { get; }

  /// <summary>Gets the `System.Text.Json.Serialization.Metadata.JsonTypeInfo.Type` for which the JSON serialization contract is being defined.</summary>
  public Type Type { get; }

  /// <summary>Access the `JsonTypeClassifier` property `JsonTypeInfo.TypeClassifier`.</summary>
  public JsonTypeClassifier TypeClassifier { get; set; }

  /// <summary>Access the `IList&lt;JsonUnionCaseInfo&gt;` property `JsonTypeInfo.UnionCases`.</summary>
  public IList<JsonUnionCaseInfo> UnionCases { get; }

  /// <summary>Access the `Func&lt;Type,object,object&gt;` property `JsonTypeInfo.UnionConstructor`.</summary>
  public Func<Type,object,object> UnionConstructor { get; set; }

  /// <summary>Access the `Func&lt;object,ValueTuple&lt;Type,object&gt;&gt;` property `JsonTypeInfo.UnionDeconstructor`.</summary>
  public Func<object,ValueTuple<Type,object>> UnionDeconstructor { get; set; }

  /// <summary>Gets or sets the type-level `System.Text.Json.Serialization.JsonUnmappedMemberHandling` override.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification. -or- Unmapped member handling is only supported for `System.Text.Json.Serialization.Metadata.JsonTypeInfoKind.Object`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An invalid `System.Text.Json.Serialization.JsonUnmappedMemberHandling` value was specified.</exception>
  public Nullable<JsonUnmappedMemberHandling> UnmappedMemberHandling { get; set; }

  /// <summary>Creates a blank `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance for the current `System.Text.Json.Serialization.Metadata.JsonTypeInfo`.</summary>
  /// <param name="propertyType">The declared type for the property.</param>
  /// <param name="name">The property name used in JSON serialization and deserialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyType` or `name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`propertyType` cannot be used for serialization.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification.</exception>
  /// <returns>A blank `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance.</returns>
  public JsonPropertyInfo CreateJsonPropertyInfo(Type propertyType, string name);

  /// <summary>Creates a blank `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance.</summary>
  /// <param name="type">The type for which contract metadata is specified.</param>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` instance the metadata is associated with.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `options` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` cannot be used for serialization.</exception>
  /// <returns>A blank `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance.</returns>
  public static JsonTypeInfo CreateJsonTypeInfo(Type type, JsonSerializerOptions options);

  /// <summary>Creates a blank `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` instance the metadata is associated with.</param>
  /// <exception cref="T:System.ArgumentNullException">`options` is `null`.</exception>
  /// <returns>A blank `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance.</returns>
  public static JsonTypeInfo<T> CreateJsonTypeInfo<T>(JsonSerializerOptions options);

  /// <summary>Locks the current instance for further modification.</summary>
  public void MakeReadOnly();
}
