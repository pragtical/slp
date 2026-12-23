using System.Text.Json.Serialization.Metadata;

/// <summary>Provides helpers to create and initialize metadata for JSON-serializable types.</summary>
public class JsonMetadataServices {

  /// <summary>Gets an object that converts `System.Boolean` values.</summary>
  public static JsonConverter<bool> BooleanConverter { get; }

  /// <summary>Gets an object that converts byte array values.</summary>
  public static JsonConverter<byte[]> ByteArrayConverter { get; }

  /// <summary>Gets an object that converts `System.Byte` values.</summary>
  public static JsonConverter<byte> ByteConverter { get; }

  /// <summary>Gets an object that converts `System.Char` values.</summary>
  public static JsonConverter<char> CharConverter { get; }

  /// <summary>Gets an object that converts `System.DateTime` values.</summary>
  /// <returns>An `System.Text.Json.Serialization.JsonConverter` instance that converts `System.DateTime` values.</returns>
  public static JsonConverter<DateTime> DateTimeConverter { get; }

  /// <summary>Gets an object that converts `System.DateTimeOffset` values.</summary>
  public static JsonConverter<DateTimeOffset> DateTimeOffsetConverter { get; }

  /// <summary>Gets an object that converts `System.Decimal` values.</summary>
  public static JsonConverter<decimal> DecimalConverter { get; }

  /// <summary>Gets an object that converts `System.Double` values.</summary>
  public static JsonConverter<double> DoubleConverter { get; }

  /// <summary>Gets an object that converts `System.Guid` values.</summary>
  public static JsonConverter<Guid> GuidConverter { get; }

  /// <summary>Gets an object that converts `System.Int16` values.</summary>
  public static JsonConverter<short> Int16Converter { get; }

  /// <summary>Gets an object that converts `System.Int32` values.</summary>
  public static JsonConverter<int> Int32Converter { get; }

  /// <summary>Gets an object that converts `System.Int64` values.</summary>
  public static JsonConverter<long> Int64Converter { get; }

  /// <summary>Gets an object that converts `System.Json.JsonArray` values.</summary>
  public static JsonConverter<JsonArray> JsonArrayConverter { get; }

  /// <summary>Returns a `System.Text.Json.Serialization.JsonConverter` instance that converts `System.Text.Json.JsonDocument` values.</summary>
  public static JsonConverter<JsonDocument> JsonDocumentConverter { get; }

  /// <summary>Gets a JSON converter that converts `System.Text.Json.JsonElement` values.</summary>
  public static JsonConverter<JsonElement> JsonElementConverter { get; }

  /// <summary>Gets an object that converts `System.Text.Json.Nodes.JsonNode` values.</summary>
  public static JsonConverter<JsonNode> JsonNodeConverter { get; }

  /// <summary>Gets an object that converts `System.Json.JsonObject` values.</summary>
  public static JsonConverter<JsonObject> JsonObjectConverter { get; }

  /// <summary>Gets an object that converts `System.Json.JsonValue` values.</summary>
  public static JsonConverter<JsonValue> JsonValueConverter { get; }

  /// <summary>Returns a `System.Text.Json.Serialization.JsonConverter` instance that converts `System.Memory` values.</summary>
  public static JsonConverter<Memory<byte>> MemoryByteConverter { get; }

  /// <summary>Gets an object that converts `System.Object` values.</summary>
  public static JsonConverter<object> ObjectConverter { get; }

  /// <summary>Returns a `System.Text.Json.Serialization.JsonConverter` instance that converts `System.ReadOnlyMemory` values.</summary>
  public static JsonConverter<ReadOnlyMemory<byte>> ReadOnlyMemoryByteConverter { get; }

  /// <summary>Gets an object that converts `System.SByte` values.</summary>
  public static JsonConverter<sbyte> SByteConverter { get; }

  /// <summary>Gets an object that converts `System.Single` values.</summary>
  public static JsonConverter<float> SingleConverter { get; }

  /// <summary>Gets an object that converts `System.String` values.</summary>
  public static JsonConverter<string> StringConverter { get; }

  /// <summary>Gets a JSON converter that converts `System.TimeSpan` values.</summary>
  public static JsonConverter<TimeSpan> TimeSpanConverter { get; }

  /// <summary>Gets an object that converts `System.UInt16` values.</summary>
  public static JsonConverter<ushort> UInt16Converter { get; }

  /// <summary>Gets an object that converts `System.UInt32` values.</summary>
  public static JsonConverter<uint> UInt32Converter { get; }

  /// <summary>Gets an object that converts `System.UInt64` values.</summary>
  public static JsonConverter<ulong> UInt64Converter { get; }

  /// <summary>Gets an object that converts `System.Uri` values.</summary>
  public static JsonConverter<Uri> UriConverter { get; }

  /// <summary>Gets an object that converts `System.Version` values.</summary>
  public static JsonConverter<Version> VersionConverter { get; }

  /// <summary>Returns a `System.Text.Json.Serialization.JsonConverter` instance that converts `System.DateOnly` values.</summary>
  public static JsonConverter<DateOnly> DateOnlyConverter { get; }

  /// <summary>Returns a `System.Text.Json.Serialization.JsonConverter` instance that converts `System.Half` values.</summary>
  public static JsonConverter<Half> HalfConverter { get; }

  /// <summary>Returns a `System.Text.Json.Serialization.JsonConverter` instance that converts `System.TimeOnly` values.</summary>
  public static JsonConverter<TimeOnly> TimeOnlyConverter { get; }

  /// <summary>Returns a `System.Text.Json.Serialization.JsonConverter` instance that converts `System.Int128` values.</summary>
  public static JsonConverter<Int128> Int128Converter { get; }

  /// <summary>Returns a `System.Text.Json.Serialization.JsonConverter` instance that converts `System.UInt128` values.</summary>
  public static JsonConverter<UInt128> UInt128Converter { get; }

  /// <summary>Access the `JsonConverter&lt;BFloat16&gt;` property `JsonMetadataServices.BFloat16Converter`.</summary>
  public static JsonConverter<BFloat16> BFloat16Converter { get; }

  /// <summary>Access the `JsonConverter&lt;Decimal128&gt;` property `JsonMetadataServices.Decimal128Converter`.</summary>
  public static JsonConverter<Decimal128> Decimal128Converter { get; }

  /// <summary>Access the `JsonConverter&lt;Decimal32&gt;` property `JsonMetadataServices.Decimal32Converter`.</summary>
  public static JsonConverter<Decimal32> Decimal32Converter { get; }

  /// <summary>Access the `JsonConverter&lt;Decimal64&gt;` property `JsonMetadataServices.Decimal64Converter`.</summary>
  public static JsonConverter<Decimal64> Decimal64Converter { get; }

  /// <summary>Creates serialization metadata for an array.</summary>
  /// <param name="options">The serialization and deserialization options to use.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TElement[]> CreateArrayInfo<TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TElement[]> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Concurrent.ConcurrentQueue`.</summary>
  /// <param name="options">The serialization and deserialization options to use.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateConcurrentQueueInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Concurrent.ConcurrentStack`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateConcurrentStackInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.Dictionary`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateDictionaryInfo<TCollection,TKey,TValue>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates serialization metadata for types assignable to `System.Collections.Generic.IAsyncEnumerable`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateIAsyncEnumerableInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.ICollection`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateICollectionInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.IDictionary`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateIDictionaryInfo<TCollection>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.IDictionary`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateIDictionaryInfo<TCollection,TKey,TValue>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.IEnumerable`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateIEnumerableInfo<TCollection>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.IEnumerable`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateIEnumerableInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.IList`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateIListInfo<TCollection>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.IList`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateIListInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for `System.Collections.Immutable.ImmutableDictionary` and types assignable to `System.Collections.Generic.IReadOnlyDictionary`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <param name="createRangeFunc">A method to create an immutable dictionary instance.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateImmutableDictionaryInfo<TCollection,TKey,TValue>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo, Func<IEnumerable<KeyValuePair<TKey,TValue>>,TCollection> createRangeFunc);

  /// <summary>Creates metadata for non-dictionary immutable collection types.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <param name="createRangeFunc">A method to create an immutable dictionary instance.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateImmutableEnumerableInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo, Func<IEnumerable<TElement>,TCollection> createRangeFunc);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.IReadOnlyDictionary`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateIReadOnlyDictionaryInfo<TCollection,TKey,TValue>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.ISet`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateISetInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Call `JsonMetadataServices.CreateIReadOnlySetInfo(options, collectionInfo)` to obtain a `JsonTypeInfo&lt;TCollection&gt;` value.</summary>
  public static JsonTypeInfo<TCollection> CreateIReadOnlySetInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.List`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateListInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates serialization metadata for `System.Memory`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<Memory<TElement>> CreateMemoryInfo<TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<Memory<TElement>> collectionInfo);

  /// <summary>Creates metadata for a complex class or struct.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="objectInfo">Provides serialization metadata about an object type with constructors, properties, and fields.</param>
  /// <exception cref="T:System.ArgumentNullException">`options` or `objectInfo` is `null`.</exception>
  /// <returns>A `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance representing the class or struct.</returns>
  public static JsonTypeInfo<T> CreateObjectInfo<T>(JsonSerializerOptions options, JsonObjectInfoValues<T> objectInfo);

  /// <summary>Call `JsonMetadataServices.CreateUnionInfo(options, unionInfo)` to obtain a `JsonTypeInfo&lt;T&gt;` value.</summary>
  public static JsonTypeInfo<T> CreateUnionInfo<T>(JsonSerializerOptions options, JsonUnionInfoValues<T> unionInfo);

  /// <summary>Creates metadata for a property or field.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="propertyInfo">Provides serialization metadata about the property or field.</param>
  /// <returns>A `System.Text.Json.Serialization.Metadata.JsonPropertyInfo` instance initialized with the provided metadata.</returns>
  public static JsonPropertyInfo CreatePropertyInfo<T>(JsonSerializerOptions options, JsonPropertyInfoValues<T> propertyInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Queue`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <param name="addFunc">A method for adding elements to the collection when using the serializer's code-paths.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateQueueInfo<TCollection>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo, Action<TCollection,object> addFunc);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.Queue`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateQueueInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates serialization metadata for `System.ReadOnlyMemory`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<ReadOnlyMemory<TElement>> CreateReadOnlyMemoryInfo<TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<ReadOnlyMemory<TElement>> collectionInfo);

  /// <summary>Creates metadata for types assignable to `System.Collections.Stack`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <param name="addFunc">A method for adding elements to the collection when using the serializer's code-paths.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateStackInfo<TCollection>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo, Action<TCollection,object> addFunc);

  /// <summary>Creates metadata for types assignable to `System.Collections.Generic.Stack`.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <param name="collectionInfo">Provides serialization metadata about the collection type.</param>
  /// <returns>Serialization metadata for the given type.</returns>
  public static JsonTypeInfo<TCollection> CreateStackInfo<TCollection,TElement>(JsonSerializerOptions options, JsonCollectionInfoValues<TCollection> collectionInfo);

  /// <summary>Creates metadata for a primitive or a type with a custom converter.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <returns>A `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance representing the type.</returns>
  public static JsonTypeInfo<T> CreateValueInfo<T>(JsonSerializerOptions options, JsonConverter converter);

  /// <summary>Creates a `System.Text.Json.Serialization.JsonConverter` instance that converts `T` values.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <returns>A `System.Text.Json.Serialization.JsonConverter` instance that converts `T` values.</returns>
  public static JsonConverter<T> GetEnumConverter<T>(JsonSerializerOptions options);

  /// <summary>Creates a `System.Text.Json.Serialization.JsonConverter` instance that converts `T??` values.</summary>
  /// <param name="options">The `System.Text.Json.JsonSerializerOptions` to use for serialization and deserialization.</param>
  /// <returns>A `System.Text.Json.Serialization.JsonConverter` instance that converts `T??` values</returns>
  public static JsonConverter<Nullable<T>> GetNullableConverter<T>(JsonSerializerOptions options);

  /// <summary>Creates a `System.Text.Json.Serialization.JsonConverter` instance that converts `T??` values.</summary>
  /// <param name="underlyingTypeInfo">Serialization metadata for the underlying nullable type.</param>
  /// <returns>A `System.Text.Json.Serialization.JsonConverter` instance that converts `T??` values</returns>
  public static JsonConverter<Nullable<T>> GetNullableConverter<T>(JsonTypeInfo<T> underlyingTypeInfo);

  /// <summary>Gets a type converter that throws a `System.NotSupportedException`.</summary>
  /// <returns>A `System.Text.Json.Serialization.JsonConverter` instance that throws `System.NotSupportedException`</returns>
  public static JsonConverter<T> GetUnsupportedTypeConverter<T>();
}
