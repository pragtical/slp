using System.Text.Json.Serialization.Metadata;

/// <summary>Provides JSON serialization-related metadata about a type.</summary>
public class JsonTypeInfo<T> : JsonTypeInfo {

  /// <summary>Gets or sets a parameterless factory to be used on deserialization.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` instance has been locked for further modification. -or- A parameterless factory is not supported for the current metadata `System.Text.Json.Serialization.Metadata.JsonTypeInfo.Kind`.</exception>
  public Func<T> CreateObject { get; set; }

  /// <summary>Serializes an instance of `T` using `System.Text.Json.Serialization.JsonSourceGenerationOptionsAttribute` values specified at design time.</summary>
  public Action<Utf8JsonWriter,T> SerializeHandler { get; }

  /// <summary>Access the `Func&lt;Type,object,T&gt;` property `JsonTypeInfo.UnionConstructor`.</summary>
  public Func<Type,object,T> UnionConstructor { get; set; }

  /// <summary>Access the `Func&lt;T,ValueTuple&lt;Type,object&gt;&gt;` property `JsonTypeInfo.UnionDeconstructor`.</summary>
  public Func<T,ValueTuple<Type,object>> UnionDeconstructor { get; set; }
}
